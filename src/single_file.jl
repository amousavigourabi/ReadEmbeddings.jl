module SingleFile

const Word = String
const WordVector = Vector{Float64}

const LanguageMultiEmbeddings = Dict{Word, Vector{WordVector}}
const LanguageEmbeddings = Dict{Word, WordVector}

const FileHandle = String

const remove_sense_id = r"_[^_]+$" => ""

function clean_label(label::AbstractString)::String
  return replace(label, remove_sense_id)
end

function parse_vector(line::Vector{T})::WordVector where T <: AbstractString
  @views return parse.(Float64, line[2:end])
end

function import_embeddings(handle::FileHandle)::LanguageEmbeddings
  embeddings = LanguageEmbeddings()
  open(handle, "r") do io
    readline(io)
    for line in eachline(io)
      split_line = split(line)
      label = split_line[1]
      word_vector = parse_vector(split_line)
      embeddings[label] = word_vector
    end
  end
  return embeddings
end

function import_embeddings_multi(handle::FileHandle)::LanguageMultiEmbeddings
  embeddings = LanguageMultiEmbeddings()
  open(handle, "r") do io
    readline(io)
    for line in eachline(io)
      split_line = split(line, " ")
      label = clean_label(split_line[1])
      word_vector = parse_vector(split_line)
      if !haskey(embeddings, label)
        embeddings[label] = [word_vector]
      else
        push!(embeddings[label], word_vector)
      end
    end
  end
  return embeddings
end

export import_embeddings, import_embeddings_multi, LanguageEmbeddings, LanguageMultiEmbeddings

end
