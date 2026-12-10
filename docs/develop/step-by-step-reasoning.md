---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Step-by-step reasoning {#step-by-step-reasoning}

ITS Hub includes algorithms that go beyond generating complete responses. These algorithms build solutions one step at a time, using a process reward model \(PRM\) to evaluate each reasoning step and steer the generation toward better paths.

-   Beam Search: Explores multiple reasoning paths in parallel, keeping only the most promising ones at each step.
-   Particle Filtering: Maintains a diverse set of candidate solutions and uses probabilistic resampling to focus on promising directions.
-   Entropic Particle Filtering: An advanced variant that prevents the algorithm from converging too early, which is useful for problems that require many reasoning steps.

These algorithms require a process-reward model with additional infrastructure setup and the experimental installation \(pip install its-hub\[experimental\]\). They are particularly effective for mathematical reasoning and multi-step problem solving.

For setup instructions and usage examples, see the ITS Hub documentation.

-   For advanced configuration and all available algorithms, see the algorithm reference.
-   To manage concurrency when handling multiple requests, see the orchestration guide.

## Additional resources

-   [ITS Hub documentation](https://github.com/Red-Hat-AI-Innovation-Team/its_hub)
