platform 'osx-15-x86_64' do |plat|
  plat.inherit_from_default
  plat.cross_compiled true
  plat.brew '/opt/homebrew/bin/brew'

  packages = %w[automake cmake pkg-config]
  plat.provision_with "su test -c '/opt/homebrew/bin/brew install #{packages.join(' ')}'"

  plat.output_dir File.join('apple', '15', 'PC1', 'x86_64')
end
