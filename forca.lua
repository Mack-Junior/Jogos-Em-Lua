local palavra = "mundo"
local descobertas = {}
for i = 1, #palavra do
    descobertas[i] = false
end
for tentativas = #palavra + 5, 0, -1 do
    print("Tentativas restantes:", tentativas)
    for i = 1, #palavra do
        local letra = palavra:sub(i, i)
        if descobertas[i] then
            io.write(letra, " ")
        else
            io.write("_ ")
        end
    end
    print("\nDigite uma letra")
    local input = io.read()
    local letra = input:sub(1, 1):lower()
    for i = 1, #palavra do
        if letra == palavra:sub(i, i) then
            descobertas[i] = true
        end
    end
    local ganhou = true
    for i = 1, #descobertas do
        if not descobertas[i] then
            ganhou = false
            break
        end
    end
    if ganhou then
        print("VOCÊ GANHOUUU")
        print("A palavra era: ", palavra)
        break
    end
end
