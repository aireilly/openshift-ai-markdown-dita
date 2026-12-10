---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Bias metrics {#using-bias-metrics}

You can use the following bias metrics in Red Hat OpenShift AI:

Statistical Parity Difference
:   *Statistical Parity Difference* \(SPD\) is the difference in the probability of a favorable outcome prediction between unprivileged and privileged groups. The formal definition of SPD is the following:

![SPD definition](../images/bias-metric-spd.png)

-   *ŷ* = 1 is the favorable outcome.
-   *Dᵤ* and *Dₚ* are the unprivileged and privileged group data.

You can interpret SPD values as follows:

-   A value of `0` means that the model is behaving fairly for a selected attribute \(for example, race, gender\).
-   A value in the range `-0.1` to `0.1` means that the model is reasonably fair for a selected attribute. Instead, you can attribute the difference in probability to other factors, such as the sample size.
-   A value outside the range `-0.1` to `0.1` indicates that the model is unfair for a selected attribute.
-   A negative value indicates that the model has bias against the unprivileged group.
-   A positive value indicates that the model has bias against the privileged group.

Disparate Impact Ratio
:   *Disparate Impact Ratio* \(DIR\) is the ratio of the probability of a favorable outcome prediction for unprivileged groups to that of privileged groups. The formal definition of DIR is the following:

![DIR definition](../images/bias-metric-dir.png)

-   *ŷ* = 1 is the favorable outcome.
-   *Dᵤ* and *Dₚ* are the unprivileged and privileged group data.

The threshold to identify bias depends on your own criteria and specific use case.

For example, if your threshold for identifying bias is represented by a DIR value below `0.8` or above `1.2`, you can interpret the DIR values as follows:

-   A value of `1` means that the model is fair for a selected attribute.
-   A value of between `0.8` and `1.2` means that the model is reasonably fair for a selected attribute.
-   A value below `0.8` or above `1.2` indicates bias.
