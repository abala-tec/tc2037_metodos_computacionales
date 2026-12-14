defmodule Contador do 
    def sep(texto) do
        texto 
        |> String.trim()
        |> String.downcase()
        |> String.split()
    end

    def crearMapa(lista) do
        Enum.reduce(lista, %{}, fn x, mapa -> 
            if Map.has_key?(mapa,x) do 
                Map.put(mapa,x, mapa[x]+1 ) 
            else 
                Map.put(mapa, x, 1) end  
            end)
    end

    def ordenarMapa(mapa) do
        Enum.sort_by(mapa, fn {_llave, valor} -> valor end)
    end

    def tresPrimeros(lista) do
        lista
        |> Enum.reverse()
        |> Enum.take(3)
        |> Enum.reduce(0, fn {clave, valor},x -> if x < 3 valor do 
                IO.puts("#{clave}: #{valor}") 
                x=valor 
            else 
                IO.puts("#{clave}: #{valor}") 
                
            end 
        end)
    end

    def contar(texto) do 
        texto
        |>sep()
        |>crearMapa()
        |>ordenarMapa()
        |>tresPrimeros()
    end
end

texto = File.read!("texto-contador.txt")
contados = Contador.contar(texto)
IO.inspect contados

#mejores = Contador.mejores(mapa)
#IO.inspect mejores

# crear mapa
# pasar a minusculas
# separar palabras
    # si esta en mapa agregar un a su contador
    # si no esta en mapa agregar