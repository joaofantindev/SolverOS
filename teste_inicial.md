# GERAR BASE DO SISTEMA
 AGENT DEVE: 
- pegar a imagem do void linux
- fazer um fork dela
- criar novo sistema a partir dessas modificações:
usar a ferramenta rea para ajuda no processo
troca de nome: SolverOS
troca de logo: imagem(solver_icon.png)
foco> criar um sistema muito leve, com interface grafica apenas contendo a logo de fundo, seus apps padrao com fontes e icones mais leves possivel, animações(zero animações), tudo o mais otimizado possivel

foco principal: refazer o fork em Rust, não precisa ser o sistema todo, mas com foco no que seria otimo ser em rust


---

# OBJETIV0
o projeto deve ser um sistema para SysAdmin
entao o ideal, é ser compativel com windows 10 e 11, windows server 2022 e linux (Debian) para gerenciamento de usuarios, contas, grupos, cameras e segurança

- creio que é bom ter uma area ja de pre instalação de ferramentas, sei que vai pesar o sistema, mas nesse caso não tem o que ser feito

observação: cada arquivo modificado ou pasta, deve ter um commit, para acumular commits
repositorio: git remote add origin https://github.com/joaofantindev/SolverOS.git
