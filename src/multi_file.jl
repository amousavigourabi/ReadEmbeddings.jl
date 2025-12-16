module MultiFile

using ReadEmbeddings

const Language = String

const LanguageMultiEmbeddings = ReadEmbeddings.SingleFile.LanguageMultiEmbeddings
const LanguageEmbeddings = ReadEmbeddings.SingleFile.LanguageEmbeddings
const FileHandle = ReadEmbeddings.SingleFile.FileHandle

const MultiLanguageMultiEmbeddings = Dict{Language, LanguageMultiEmbeddings}
const MultiLanguageEmbeddings = Dict{Language, LanguageEmbeddings}

const Handles = Vector{FileHandle}

const remove_extension = r"\.[^.]+$" => ""
const remove_parents = r"^.+[/\\\\]" => ""

function clean_label(label::AbstractString)::String
  return replace(replace(label, remove_parents), remove_extension)
end

function import_embeddings(handles::Handles)::MultiLanguageEmbeddings
  embeddings = MultiLanguageEmbeddings()
  for handle in handles
    language_label = clean_label(handle)
    embeddings[language_label] = ReadEmbeddings.SingleFile.import_embeddings(handle)
  end
  return embeddings
end

function import_embeddings_multi(handles::Handles)::MultiLanguageMultiEmbeddings
  embeddings = MultiLanguageMultiEmbeddings()
  for handle in handles
    language_label = clean_label(handle)
    embeddings[language_label] = ReadEmbeddings.SingleFile.import_embeddings_multi(handle)
  end
  return embeddings
end

export import_embeddings, import_embeddings_multi, MultiLanguageEmbeddings, MultiLanguageMultiEmbeddings

end
