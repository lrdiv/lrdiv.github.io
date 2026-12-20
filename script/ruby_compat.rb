# Liquid 4.0.3 (pinned by github-pages 223) calls Object#tainted?/untaint,
# which were removed in Ruby 3.2. Local-only shim; not loaded on GitHub Pages; required from the Gemfile.
class Object
  def tainted?; false; end unless method_defined?(:tainted?)
  def untaint; self; end unless method_defined?(:untaint)
end
