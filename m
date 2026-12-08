Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734033;
	b=bUwngijimwULQh9RWq36Wh0i+0ETX8R4FAcgg3TLr/Y671wmnEW9/DuSan/mtDG3/JYu
	 Hzsrh8bfUmHfvue55ZtAvugeJZPF0cJ22Ju3l2pA/PNqfwnc+Riga96pQHAhuqjqCxUR9
	 xaMATP2USnmW0CkbB9ADcOLLjUH4eyqtdW2WYoNEMXf5cCEzBjAylLOJuRcgA9/qDfhD9
	 MPg/IvLm3621Zug+EwOc5o8hKrirgaf633qewBoTynkYw9Gw7+GLiICKUa7KRIsrlSBd6
	 /MFj1+Ue7MkqVpszZ7+3QxUAu2ovoG2pLB9yv2O2loj2mJ7YIscu3oUDPFYUzubUUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0AteybnBuRCzyzraDiXnJksj/MeeVFSyfG1Igx/ljxI=;
	b=t3kmovgU+HPBJ3MiXYTA4T3h+DbVBQt+Mh42QaSglE34t1XHVwftECJ1W8wiu0TFHu9u
	 Cgz6I9DTTg0exphvTDv3eZ8lza4NQy2QZ21z2/lY/N9ahQSUfmav8v4/Yj30zF8qkkAQe
	 AS/qS0at3paC57kSgZQyPs/H6AzU+vqaI37zbj/9cto0Onq9QTQoCYEKOsKQSdWDHMc4s
	 p3BtOE0xMj/H0FU9LyXQlzKdcDa+SpswZNWg/FwZMP9vSWaUhyfnjcDcT4ftQncd/jMuV
	 uxbQp6RAJ9Ea9ICp/u1ZT2GRXPKJhI1LdREbtZ4nGnp9dVMn7mgnfa4RFhjHFPL8kGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0H06Bjc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0948606A6B0;
	Tue,  8 Dec 2026 12:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0H06Bjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663731F00936;
	Tue,  8 Dec 2026 12:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734033;
	bh=0AteybnBuRCzyzraDiXnJksj/MeeVFSyfG1Igx/ljxI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q0H06BjcP04IZbdd+LvwOq3YfZZRC66QaaemC1miSme7VGtSk9EDqbxde7ar9umJN
	 GUMDEgm5G3beFsJFkRlUcPgVVyv91Ppm3Uz4zlc3JNL+e3eZh6X5/2ZzDaYFwpfQ82
	 HjnEwKYqKj14YfhvKnPTfG/XBgKIENzd/lSbMLEYJ2V67lIik+DcVloMXwSbs16NJt
	 HvtBRDIOJx2yJgGNvVnXQd2sb/Be8tyOBYr4B6IZe/mYgqJEzDSDfcSLk06HSxpcMV
	 yF9Rarqpmm5l0+YUfPGFdzGlQEodhQJ9Ry5/NPLTLDc05ZltqElVtho29f2iuoBjBB
	 XNCbEp7uf8iWg==
Message-ID: <sashiko-outbox-256516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953 and MSM8996 IPA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:47:13 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] dt-bindings: net: qcom,ipa: missing dmas and dma-names for
  IPA v2.x
- [Medium] dt-bindings: net: qcom,ipa: bogus dma interrupt required for
  IPA v2.x
- [Medium] dt-bindings: net: qcom,ipa: incomplete allOf reg and
  interrupt constraints
- [Medium] dt-bindings: net: qcom,ipa: GSI firmware allOf rule breaks
  IPA v2.x
- [Medium] dt-bindings: net: qcom,ipa: required iommus rejects
  IOMMU-less IPA v2.x
- [Low] dt-bindings: net: qcom,ipa: empty commit message body for schema
  changes
--

commit 04f12dfaff6b75dd6661a82e3ee1de1e8c94da5f
Author: Nickolay Goppen <setotau@mainlining.org>

> dt-bindings: net: qcom,ipa: add support for MSM8953 and MSM8996 IPA
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
Could the commit message explain the IPA v2.x hardware differences (no GSI
or SMP2P, BAM DMA instead) that motivate the reg, interrupt,
qcom,smem-states, and allOf schema changes?

> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Docume=
ntation/devicetree/bindings/net/qcom,ipa.yaml
> index 38e3830512feb..49ab9daa85d48 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml

[ ... ]

> @@ -86,16 +92,22 @@ properties:
>      const: core
> =20
>    interrupts:
> +    minItems: 2
> +    maxItems: 4
>      items:
>        - description: IPA interrupt (hardware IRQ)
> -      - description: GSI interrupt (hardware IRQ)
> +      - description: GSI or BAM DMA interrupt (hardware IRQ)
>        - description: Modem clock query interrupt (smp2p interrupt)
>        - description: Modem setup ready interrupt (smp2p interrupt)
> =20
>    interrupt-names:
> +    minItems: 2
> +    maxItems: 4
>      items:
>        - const: ipa
> -      - const: gsi
> +      - enum:
> +          - gsi
> +          - dma
>        - const: ipa-clock-query
>        - const: ipa-setup-ready

[Severity: Medium]
Should IPA v2.x nodes declare a dma interrupt here?

On IPA v2.x, BAM DMA is modeled as a separate qcom,bam-dma node whose
driver claims the BAM IRQ in bam_dma_probe().  In drivers/net/ipa/,
ipa_interrupt_init() only requests the "ipa" interrupt on IPA v2.x (bam.c
never requests an IRQ and ipa_smp2p_init() returns early), so requiring a
second "dma" interrupt forces DT nodes to duplicate an unused IRQ.  IPA
v2.x should have a single "ipa" interrupt (minItems: 1 at top level,
maxItems: 1 and const: ipa in the IPA v2.x branch).

> @@ -196,9 +208,30 @@ required:
>    - clocks
>    - interrupts
>    - interconnects
> -  - qcom,smem-states

[Severity: Medium]
Should iommus also be moved out of top-level required into the IPA v3.x+
else branch?

ipa_smem_init() explicitly supports IPA v2.x without an IOMMU domain and
only requires one for IPA versions above v2.6L.  Leaving iommus
unconditionally required causes dtbs_check to reject valid IOMMU-less IPA
v2.x nodes such as MSM8996.

>  allOf:
> +  # IPA v2.x has no GSI and no SMP2P interrupts
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8953-ipa
> +              - qcom,msm8996-ipa
> +    then:
> +      properties:
> +        reg:
> +          maxItems: 2
> +        interrupts:
> +          maxItems: 2
> +        interrupt-names:
> +          items:
> +            - const: ipa
> +            - const: dma

[Severity: Medium]
Should this schema declare and require dmas and dma-names for IPA v2.x?

For IPA v2.x, bam_channel_init_one() unconditionally calls
dma_request_chan() for cmd_tx, ap_lan_rx, ap_modem_tx, and ap_modem_rx,
which requires dmas and dma-names on the DT node.  Because neither
property is defined and the schema has additionalProperties: false, any
IPA v2.x node that passes dtbs_check fails probe with -ENODEV, while
working DT nodes fail validation.  Declaring dmas and dma-names, requiring
them in the IPA v2.x branch, and disallowing them in the else branch would
match the driver.

> +    else:
> +      required:
> +        - qcom,smem-states

[Severity: Medium]
Does relaxing top-level reg, reg-names, interrupts, and interrupt-names to
minItems: 2 regress validation for all existing IPA v3.x+ GSI SoCs?

The else branch only requires qcom,smem-states, so GSI DT nodes missing
the mandatory gsi register space or SMP2P interrupts (or naming the second
interrupt "dma") now pass dtbs_check even though gsi_reg_init(),
gsi_irq_init(), and ipa_smp2p_init() require them.  In the IPA v2.x then
branch, reg-names also lacks maxItems: 2, and qcom,smem-states and
qcom,smem-state-names are not disallowed with false.

>    # If qcom,gsi-loader is present, modem-init must not be present
>    - if:
>        required:

[Severity: Medium]
Does this GSI firmware loader rule break IPA v2.x nodes?

Because it applies to all compatibles, an IPA v2.x node that omits
qcom,gsi-loader and modem-init is forced to specify memory-region even
though ipa_probe() skips ipa_firmware_load() for IPA v2.x.  At the same
time, setting qcom,gsi-loader =3D "modem" or modem-init is still permitted
on IPA v2.x, which causes ipa_probe() to skip ipa_setup() waiting for an
SMP2P interrupt that ipa_smp2p_init() never registers.  Scoping this rule
to IPA v3.x+ and disallowing GSI-only properties (qcom,gsi-loader,
modem-init, memory-region, firmware-name) on IPA v2.x avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D15
