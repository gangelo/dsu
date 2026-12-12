# frozen_string_literal: true

RSpec.describe Dsu::Support::Fileable do
  describe 'sanity checks' do
    describe 'Dir.home' do
      it 'returns the correct mocked folder' do
        expect(Dir.home).to eq temp_folder
      end
    end

    describe 'Dir.tmpdir' do
      it 'returns the correct mocked folder' do
        expect(Dir.tmpdir).to eq temp_folder
      end
    end
  end

  describe '.project_folder_for' do
    ['.', '..', '. ', '.. ', '../outside', 'nested/name', 'nested\\name', 'C:outside'].each do |name|
      it "rejects unsafe project path #{name.inspect}" do
        expect { described_class.project_folder_for(project_name: name) }.to raise_error(I18n.t('errors.project_name_invalid', project_name: name))
      end
    end

    it 'keeps ordinary project names beneath the projects folder' do
      expect(described_class.project_folder_for(project_name: 'Daily work')).to eq(
        File.join(described_class.projects_folder, 'Daily work')
      )
    end
  end

  describe 'class methods' do
    describe '.root_folder' do
      it 'returns the users home folder' do
        expect(described_class.root_folder).to eq Dir.home
      end
    end

    describe '.temp_folder' do
      it 'returns the temp folder' do
        expect(described_class.temp_folder).to eq Dir.tmpdir
      end
    end
  end
end
