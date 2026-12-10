---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Update channels {#understanding-update-channels}

You can use update channels to specify which Red Hat OpenShift AI minor version you intend to update your Operator to. Update channels also allow you to choose the timing and level of support your updates have through the `fast`, `stable`, `stable-x.y``eus-x.y`, and `alpha` channel options.

The subscription of an installed Operator specifies the update channel, which is used to track and receive updates for the Operator. You can change the update channel to start tracking and receiving updates from a newer channel. For more information about the release frequency and the lifecycle associated with each of the available update channels, see the *Red Hat OpenShift AI Life Cycle* Knowledgebase article.

**Update channels**

<table>
<thead>
<tr><th>Channel</th><th>Support</th><th>Release frequency</th><th>Recommended environment</th></tr>
</thead>
<tbody>
<tr><td><p><code>fast</code> or <code>fast-x.y</code></p></td><td><p>One month of full support</p></td><td><p>Every month</p></td><td><p>Production environments with access to the latest product features.</p><p>Select this streaming channel with automatic updates to avoid manually upgrading every month.</p><div data-class="note" data-type="note"><p>OpenShift AI 3.0 is available only through the <code>fast-3.x</code> channel, not the general <code>fast</code> channel.</p></div></td></tr>
<tr><td><p><code>stable</code></p></td><td><p>Three months of full support</p></td><td><p>Every three months</p></td><td><p>Production environments with stability prioritized over new feature availability.</p><p>Select this streaming channel with automatic updates to access the latest stable release and avoid manually upgrading.</p></td></tr>
<tr><td><p><code>stable-x.y</code></p></td><td><p>Seven months of full support</p></td><td><p>Every three months</p></td><td><p>Production environments with stability prioritized over new feature availability.</p><p>Select numbered stable channels (such as <code>stable-2.25</code>) to plan and upgrade to the next stable release while keeping your deployment under full support.</p></td></tr>
<tr><td><p><code>eus-x.y</code></p></td><td><p>Seven months of full support followed by Extended Update Support for eleven months</p></td><td><p>Every nine months</p></td><td><p>Enterprise-grade environments that cannot upgrade within a seven month window.</p><p>Select this streaming channel if you prioritize stability over new feature availability.</p></td></tr>
<tr><td><p><code>alpha</code></p></td><td><p>One month of full support</p></td><td><p>Every month</p></td><td><p>Development environments with early-access features that might not be functionally complete.</p><p>Select this channel to use early-access features to test functionality and provide feedback during the development process. Early-access features are not supported with Red Hat production service level agreements (SLAs).</p><p>For more information about the support scope of Red Hat Technology Preview features, see <i>Technology Preview Features Support Scope</i>.</p><p>For more information about the support scope of Red Hat Developer Preview features, see <i>Developer Preview Features Support Scope</i>.</p></td></tr>
</tbody>
</table>

!!! note
    The `embedded` and `beta` channels are legacy channels that will be removed in a future release. Do not select the `embedded` or `beta` channels for a new Operator installation.

## Additional resources

-   [Red Hat OpenShift AI Life Cycle](https://access.redhat.com/support/policy/updates/rhoai-sm/lifecycle)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Developer Preview Features Support Scope](https://access.redhat.com/support/offerings/devpreview/)
