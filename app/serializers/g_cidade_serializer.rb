class GCidadeSerializer < ActiveModel::Serializer
  attributes :id, :descricao, :g_estado


  def g_estado
    estado = object.g_estado
    return nil unless estado

    {
      id: estado.id,
      descricao: estado.descricao,
      uf: estado.uf
    }
  end
end

## temporario desse jeto a performace cai muito, muitas pesquisa N+1