# Description

## Call me maybe project

Call me maybe is a function-calling system that translates natural language prompts into structured JSON function calls using a small language model (SLM) - Qwen3-0.6B. The goal is to read a natural-language request, or prompt, select the most relevant function from the available function catalogue, and generate a strictly valid JSON object containing the chosen function name and its required parameters.

The key challenge is achieving near-perfect reliability with a model that would otherwise produce valid JSON only ~30% of the time. This is solved through constrained decoding: instead of trusting the model to emit correct JSON on its own, the decoder filters the vocabulary token by token to guarantee valid structure.

Given a prompt like "What is the sum of 2 and 3?", the system produces:

```json
{
	"prompt": "What is the sum of 2 and 3?",
	"name": "fn_add_numbers",
	"parameters": {"a": 2.0, "b": 3.0}
}
```

**This project allowed me to greatly improve the following sills:**
- Data extraction
- Prompt engineering
- Schema enforcement
- Structured data generation
- API integration
- Text generation
- Sampling (probability distribution)

## Inside a Large Langage Model (LLM)

### What is a tokens ?

Generally speaking, people are familiar with the term “token” because that’s how LLM providers charge for their APIs. What’s less clear is understanding what these tokens represent in relation to text.

Think of tokens as a representation of the LLM’s alphabet. For example, LlaMa 3 has an “alphabet” of 128,000 tokens. For the LLM, these tokens are actually numbers that correspond to a sequence of letters.

You can see these numbers in OpenAI’s tokenizer tool:

![tokens](https://gen-ai.fr/wp-content/uploads/2024/04/token-anglais-1-768x448.png)

![numbers](https://gen-ai.fr/wp-content/uploads/2024/04/tokens-ids-select-768x362.png)

For an LLM, each token corresponds to an abstract internal concept that has probabilistic relationships with other tokens, just as the Chinese ideogram for “dog” (狗) is often similar to the one for “bone” (骨).

A tokenizer is the algorithm used to split a text into a sequence of tokens. Each LLM has its own tokenizer, which contains the mapping table between character sequences and tokens.

### What are logits ?

Large Language Models (LLMs) can produce varied, creative, and sometimes surprising outputs even when given the same prompt. This randomness is not a bug but a core feature of how the model samples its next token from a probability distribution.

When you ask an LLM a question, it outputs a vector of logits. Logits are raw scores the model assigns to each possible next token in its vocabulary. A logit is a real number and is converted into a probability by the softmax function.

Suppose we give the model this prompt: "Today's weather is so", the model considers every token in its vocabulary as a possible next word. For simplicity, let’s say there are only 6 tokens in the vocabulary: wonderful - cloudy - nice - hot - gloomy - delicious

The model produces one logit for each token. Here’s an example set of logits the model might output and the corresponding probabilities based on the softmax function:

|TOKEN|LOGIT|PROBABILITY|
|---|---|---|
|wonderful|1.2|0.0457|
|cloudy|2.0|0.1017|
|nice|3.5|0.4556|
|hot|3.0|0.2764|
|gloomy|1.8|0.0832|
|delicious|1.0|0.0374|

Based on this result, the token with the highest probability is “nice”. LLMs don’t always select the token with the highest probability; instead, they sample from the probability distribution to produce a different output each time. In this case, there’s a 46% probability of seeing “nice”.

For AI engineers, leveraging logits as confidence scores is essential for fine-tuning model behaviour, improving performance and reliability, detecting areas of uncertainty, and ensuring that the model’s predictions align with desired outcomes.

### Constrained decoding

We often want specific outputs when interacting with generative language models. This is especially true in programming domains, where a generated output may become a direct input to a function. But sometimes, no matter how explicit you are with your instructions, generative language models will get too creative or deviate off task.

Constrained decoding is a technique that ensure language models only return outputs that conform to our requirements.

Constrained decoding works by filtering the model's vocabulary at each generation step. A language model produces a probability distribution over every token it could emit next. A constrained decoder takes that distribution, sets the probability of every token that would break the target format to zero, and then samples from what is left.

While this technique guarantees the shape of the answer, it cannot stop hallucination of the LLM.

## Qwen3-0.6B

Qwen3-0.6B is a Small Language Model (SLM) from Alibaba released under an open-source license (Apache 2.0).

Whereas a traditional model like GPT-4 requires massive data centers and thousands of graphics cards to run, Qwen3-0.6B weighs in at just 500 MB (in its compressed version). It was designed for a specific purpose: to make artificial intelligence completely independent of the Internet and Cloud.

The strength of Qwen3-0.6B lies in the density and quality of its training data. The model was trained on a massive amount of data (36 trillion words/tokens). This is comparable to the amount used for models 20 times larger. As a result, it has developed highly optimized connections. Furthermore, despite its small size, it is capable of reading, understanding, and analyzing a text of nearly 25,000 words in a single pass.

|Performance|Classic LLM|Qwen3-0.6B|
|---|---|---|
|Financial cost|Token-based billing (very expensive)|Free|
|Confidentiality|Customer data is sent to third-party servers|Complete confidentiality. Nothing leaves the device|
|Network Dependency|Requires an internet connection|100% Offline|
|RAM dependency|Requires tens of GB of VRAM (GPU)|Less than 1 GB|

# Instructions

### Installation

```bash
# Clone the repository and enter the project directory.
git clone <repository_url>
cd Call_me_maybe
```

```bash
# Install the venv and dependencies
make install
```

### Running

```bash
# Default paths (data/input/ → data/output/)
make run
```

```bash
# Run manually with custom paths
uv run python -m src \
	--functions_definition data/input/functions_definition.json \
	--input data/input/function_calling_tests.json \
	--output data/output/function_calling_results.json
```

### Other commands
```bash
# Run with pdb debugger
make debug

# Run flake8 and mypy
make lint

# Remove caches
make clean

# Remove caches and venv
make fclean
```

# Algorithm explanation

# Design decisions

# Performance analysis

# Challenges faced

# Testing stategy

# Example usage

# Resources

- [Tokens](https://gen-ai.fr/blog/atelier/large-language-model/interieur-llm-comprendre-tokens/)
- [OpendAI Tokenizer](https://platform.openai.com/tokenizer)
- [Logits as confidence](https://medium.com/@adkananthi/logits-as-confidence-the-hidden-power-ai-engineers-need-to-unlock-in-llms-and-vlms-194d512c31f2)
- [Logits Guide](https://docs.lm-kit.com/lm-kit-net/guides/glossary/logits.html)
- [Logits Softmax and Sampling](https://machinelearningmastery.com/how-llms-choose-their-words-a-practical-walk-through-of-logits-softmax-and-sampling/)
- [Qwen3-0.6B](https://huggingface.co/Qwen/Qwen3-0.6B)
- [Qwen3-0.6B strengths](https://medium.com/@marketing_novita.ai/qwen-3-0-6b-why-small-models-still-matter-today-bb593d3efaa9)
- [Constraned decoding](https://www.aidancooper.co.uk/constrained-decoding/)
