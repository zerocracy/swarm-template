# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright (c) 2024-2026 Zerocracy
# SPDX-License-Identifier: MIT

require 'fileutils'
require 'open3'
require 'tmpdir'
require 'yaml'
require_relative 'test__helper'

# Tests for the Bashate workflow's file selection.
class TestBashateWorkflow < Minitest::Test
  def test_checks_both_shell_extensions
    Dir.mktmpdir do |dir|
      populate(dir)
      output, status = select_files(dir)
      files = output.lines.map(&:chomp).grep(%r{\A\./}).sort

      assert_predicate(status, :success?, output)
      assert_equal(['./entry.sh', './judges/with space.bash'], files)
    end
  end

  private

  def populate(dir)
    FileUtils.mkdir_p(File.join(dir, 'judges'))
    FileUtils.mkdir_p(File.join(dir, '.git'))
    ['entry.sh', 'judges/with space.bash', '.git/ignored.bash', 'notes.txt'].each do |file|
      FileUtils.touch(File.join(dir, file))
    end
  end

  def select_files(dir)
    workflow = YAML.safe_load_file(File.expand_path('../.github/workflows/bashate.yml', __dir__))
    command = workflow.fetch('jobs').fetch('bashate').fetch('steps').last.fetch('run')
    Open3.capture2e('bash', '-c', <<~BASH, chdir: dir)
      bashate() { printf '%s\\n' "$@"; }
      #{command}
    BASH
  end
end
