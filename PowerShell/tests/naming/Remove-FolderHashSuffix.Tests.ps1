Import-Module Pester

Describe 'Get-RenamedFolderName' {

  BeforeAll {
    $scriptPath = Join-Path $PSScriptRoot '..\..\scripts\naming\Remove-FolderHashSuffix.ps1'
    $resolved = Resolve-Path $scriptPath
    . $resolved
  }

  Context 'Basic hash stripping' {
    It 'removes final underscore + 6-hex hash' {
      Get-RenamedFolderName 'Chapter 1_83919d' | Should -Be 'Chapter 1'
      Get-RenamedFolderName 'Chapter 2_486c07' | Should -Be 'Chapter 2'
    }
  }

  Context 'Complex names with underscores' {
    It 'handles engineer example' {
      Get-RenamedFolderName 'Chapter 4__The_Engineer__743e09' |
      Should -Be 'Chapter 4__The_Engineer_'
    }

    It 'handles wind example' {
      Get-RenamedFolderName 'Chapter 6_.1_(1)_wind_b9c1bc' |
      Should -Be 'Chapter 6_.1_(1)_wind'
    }
  }

  Context 'Invalid hashes stay unchanged' {
    It 'does not strip non-hex or wrong length' {
      Get-RenamedFolderName 'Chapter 10_zzzzzz'  | Should -Be 'Chapter 10_zzzzzz'
      Get-RenamedFolderName 'Chapter 11_12345'   | Should -Be 'Chapter 11_12345'
      Get-RenamedFolderName 'Chapter 12_12345g'  | Should -Be 'Chapter 12_12345g'
      Get-RenamedFolderName 'Chapter 13_1234567' | Should -Be 'Chapter 13_1234567'
    }
  }

  Context 'Hash not at end' {
    It 'does not strip when hash is not terminal' {
      Get-RenamedFolderName 'Chapter 26_abcdef_notes' |
      Should -Be 'Chapter 26_abcdef_notes'
    }
  }

  Context 'Edge cases' {

    It 'handles names with no underscores at all' {
      Get-RenamedFolderName 'Chapter 99' | Should -Be 'Chapter 99'
    }

    It 'handles names ending with underscore but no hash' {
      Get-RenamedFolderName 'Chapter 100_' | Should -Be 'Chapter 100_'
    }

    It 'handles names with multiple trailing underscores' {
      Get-RenamedFolderName 'Chapter 101___' | Should -Be 'Chapter 101___'
    }

    It 'handles lowercase hex hashes' {
      Get-RenamedFolderName 'Chapter 7_ab12ef' | Should -Be 'Chapter 7'
    }

    It 'handles uppercase hex hashes' {
      Get-RenamedFolderName 'Chapter 8_AB12EF' | Should -Be 'Chapter 8'
    }

    It 'does not strip when hex is embedded inside parentheses' {
      Get-RenamedFolderName 'Chapter 9_(83919d)' | Should -Be 'Chapter 9_(83919d)'
    }

    It 'does not strip when hex is part of a longer suffix' {
      Get-RenamedFolderName 'Chapter 10_83919d_extra' | Should -Be 'Chapter 10_83919d_extra'
    }

    It 'handles unicode characters' {
      Get-RenamedFolderName 'Chap📘ter_1_83919d' | Should -Be 'Chap📘ter_1'
    }

    It 'handles spaces before the hash' {
      Get-RenamedFolderName 'Chapter 11 _83919d' | Should -Be 'Chapter 11 '
    }
  }

  Context 'Trailing underscores — should NOT change' {
    It 'keeps names ending with underscores' {
      Get-RenamedFolderName 'Chapter 14_'   | Should -Be 'Chapter 14_'
      Get-RenamedFolderName 'Chapter 15__'  | Should -Be 'Chapter 15__'
      Get-RenamedFolderName 'Chapter 16_edge_' | Should -Be 'Chapter 16_edge_'
    }
  }

  Context 'Multiple underscores before hash' {
    It 'strips only the final _<hex> suffix' {
      Get-RenamedFolderName 'Chapter 17_a_b_c_abcdef' |
      Should -Be 'Chapter 17_a_b_c'

      Get-RenamedFolderName 'Chapter 18__a__b__c__123abc' |
      Should -Be 'Chapter 18__a__b__c_'
    }
  } 


  Context 'Special characters' {
    It 'handles bracketed and parenthesized names' {
      Get-RenamedFolderName 'Chapter 19_[draft]_a1b2c3' | Should -Be 'Chapter 19_[draft]'
      Get-RenamedFolderName 'Chapter 20_(final)_f00baa' | Should -Be 'Chapter 20_(final)'
      Get-RenamedFolderName 'Chapter 21_[]_abcdef'      | Should -Be 'Chapter 21_[]'
    }
  }

  Context 'Dots in names' {
    It 'handles dotted chapter names' {
      Get-RenamedFolderName 'Chapter 22.v2_abcdef'   | Should -Be 'Chapter 22.v2'
      Get-RenamedFolderName 'Chapter 23.1.5_123abc'  | Should -Be 'Chapter 23.1.5'
    }
  }

  Context 'Hash not at end — should NOT change' {
    It 'does not strip when hash is not terminal' {
      Get-RenamedFolderName 'Chapter 26_abcdef_notes'     | Should -Be 'Chapter 26_abcdef_notes'
      Get-RenamedFolderName 'Chapter 27_notes_abcdef_extra' | Should -Be 'Chapter 27_notes_abcdef_extra'
    }
  }

  Context 'Unicode' {
    It 'handles unicode folder names' {
      Get-RenamedFolderName 'Chapître 31_abcdef' | Should -Be 'Chapître 31'
      Get-RenamedFolderName '章节 32_123abc'      | Should -Be '章节 32'
      Get-RenamedFolderName 'Kapitel 33_ffeedd'  | Should -Be 'Kapitel 33'
    }
  }

}