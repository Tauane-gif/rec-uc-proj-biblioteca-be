import Livro from "../model/Livro.js";
import type {Request, Response} from "express"; 

class LivroController extends Livro{
    /**
     * Faz a chamada ao modelo para obter a lista de Livros e devolve ao cliente
     * 
     * @param req Requisição do cliente
     * @param res Resposta do servidor
     * @returns (200) Lista de todos os Livros
     * @returns (500) Erro na consulta
     */

    static async todos(req:Request, res: Response): Promise<Response>{
        try {
            const listarLivros: Array<Livro> | null = await Livro.listarLivros(); 

            return res.status(200).json(listarLivros); 
        } catch (error) {
            console.error(`Erro ao consultar modelo. ${error}`); 

            return res 
            .status(500)
            .json({mansagem: "Não foi possível acessar a lista de Livro."}); 
        }
    }

    /**
     * Retorna um Livro específico pelo ID
     * 
     * @param req Requisição com ID de Livro 
     * @param res Resposta do servidor 
     * @returns (200) Livro encontrado 
     * @returns (400) ID inválido 
     * @returns (500) Erro interno 
     */

    static async livro(req: Request, res: Response): Promise<Response>{
        try {
            const idLivro: number = parseInt(req.params.idLivro as string); 

            if(isNaN(idLivro) || idLivro <=0){
                return res.status(400).json({mensagem: "ID do Livro inválido."})
            }

            const livro = await Livro.listarLivro(idLivro); 
            
            if(!livro){
                return res.status(404).json({mensagem: "Livro não encontrado."});
            }
            
            return res.status(200).json(livro);

        } catch (error) {
            console.error(`Erro ao acessar o modelo. ${error}`); 
            return res 
            .status(500)
            .json({mensagem:"Não foi possível recuperar o livro."});
            
        }
    }
    static async novo(req: Request, res: Response): Promise<Response>{
        try {
            const dadosRecebidosLivros = req.body; 
            const repostaModelo = await Livro.cadastrarLivro(dadosRecebidosLivros); 

            if(repostaModelo){
                return res
                .status(201)
                .json({mensagem: "Livro cadastrado com sucesso."});
            }else{
                return res.status(400).json({mensagem:"Erro ao cadastrar o Livro."}); 
            }

        } catch (error) {
            console.error(`Erro no modelo. ${error}`); 
            return res 
            .status(500)
            .json({mensagem: "Não foi possível inserir o Livro"}); 
        }
    }

}

export default LivroController; 