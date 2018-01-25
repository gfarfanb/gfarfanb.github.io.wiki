#!/usr/bin/env ruby

INPUT_DIR = '_graphviz/'
OUTPUT_DIR = 'img/'
OUTPUT_FORMAT = 'png'

def compile_dot(name)
   puts `dot -T#{OUTPUT_FORMAT} "#{INPUT_DIR}#{name}.dot" -o "#{OUTPUT_DIR}#{name}.#{OUTPUT_FORMAT}"`
   puts "[+] Image " + name + ".#{OUTPUT_FORMAT} updated"
end

Dir[INPUT_DIR + "/**/*.dot"].each do |filename|
  if File.file? filename 
  	compile_dot File.basename(filename, ".dot")
  end
end
