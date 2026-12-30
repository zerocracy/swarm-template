# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright (c) 2024-2026 Zerocracy
# SPDX-License-Identifier: MIT

require_relative 'test__helper'

# The judges CLI checks the total number of tests across the swarm.
class TestJudges < Minitest::Test
  def test_each_judge_has_a_yaml_test
    Dir.glob(File.expand_path('../judges/*/', __dir__)).each do |dir|
      name = File.basename(dir)
      next unless File.file?(File.join(dir, "#{name}.rb"))

      refute_empty Dir.glob(File.join(dir, '*.yml')), "Add a .yml test in judges/#{name}"
    end
  end
end
