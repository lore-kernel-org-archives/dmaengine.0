Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024412;
	b=xxlkcQYGLUaZishdb3Oa3cQEwm5TpZaRAYo6W437OV8zWDSoRXIN/QFWKJm7o8XvpIjj
	 4nC4s8ybI2Bdxy9B2Nu77XTw+J1U4WCvRYr8CUZMAuO8l7jHxtwN48Vh+3PgeeeTlhfjj
	 kzpGiBrC1MN7bdgu7rnMSHl2ZZYAGuB2ZvLsC6kVq0SWK7/bZkjTEBAraGCcvjsY+t90w
	 u65qmFIbT+5yZ9ecWWlUx2V2+6qG9qRUvwYhKvFHHFhKyqfW6sFjwzGjAgJg/vFjH0wed
	 +Qmu3n5Zysrmvp6LJVMFHAh98/XOVdokkzzIngV8Kod5UCeTmemObmOaAhOlznp6GCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hewPSOO3GNf35pNo9cb3QnAT1sTFo+9+ZsPOT02A5u8=;
	b=mBIHSUWE/x9UI+Q4FNRUZyvhhI1QA/cFqtAGeiInZLTKZ/x0My6dzNiYs88oLlZ7O4bh
	 4fFhJ5phFo0N5BWNNDEXjGuN6pjJSfHAIvxtawsqoRivmrpWiHsA9rQsU9v+i3SC8wjDk
	 o5QgKOde06jWkwQS9Pzs9s35CRmZGtTTWxBJA2D3k2EUM7QROn1PwWdmACusdp9pQqqXK
	 U1VDhwbWWcBfZUlgbL7lg3Ysu/0ewSgInHPz7A/IuV1pT98DpG7lcTJayG8p7/Rw0qGLS
	 MBUNCRyCv6hU6DTpc9VGxjhbFCDvkOg/3N8uyBvtMevXfCwQYOx3MpoxuxebCt2oFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UoeTjLMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D939606A327;
	Fri, 11 Dec 2026 21:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UoeTjLMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96D61F01562;
	Fri, 11 Dec 2026 21:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024412;
	bh=hewPSOO3GNf35pNo9cb3QnAT1sTFo+9+ZsPOT02A5u8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UoeTjLMrT93gFjhv/+lwoZaqqar8+6ltFAa02J2TYRhFqW57GKC0GTgf2uwLDEM5J
	 YOSRhDVmOTNxM5kolOoTP6AqJPqiVVyn1OWJr6lfQ7MMRUxTkpjLEmKVZTkNHF9M8p
	 Z9HetkCcFLccwKpskFXnWy82K9nQ0A/jB4Mfe5X07CcOu3MJ/jioM5+edCQo3EGEmo
	 37gESTLQg2lfXEIABtTx1wtQcY/4uSLiI42KbMOQaJiM9SAgNUANHekidwGK6AiUPP
	 23RRTI1eBXhIFBEhAu1ZlUCZApANtAtCUoLEWRk6YpjV7u5xQlBIEK3b26OID9vy5e
	 w+jyibd+um9uA==
Message-ID: <sashiko-outbox-264635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/14] dt-bindings: net: qcom,ipa: add support for
 MSM8953 and MSM8996 IPA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-12-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-12-262afa3b27bc@mainlining.org>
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
Date: Fri, 11 Dec 2026 21:26:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: net: qcom,ipa: missing minItems on top-level
  interrupts
- [Medium] dt-bindings: net: qcom,ipa: GSI else branch relaxes
  interrupts to minItems 2
- [Low] dt-bindings: net: qcom,ipa: memory-region description omits IPA
  v2.x usage
--

commit e18620c19a14caef5c930f15b5c122a16efae31f
Author: Nickolay Goppen <setotau@mainlining.org>

dt-bindings: net: qcom,ipa: add support for MSM8953 and MSM8996 IPA

This patch adds the qcom,msm8953-ipa and qcom,msm8996-ipa compatibles to
the Qualcomm IPA devicetree binding and splits the schema constraints
between BAM-based IPA v2.x and GSI-based revisions.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Docume=
ntation/devicetree/bindings/net/qcom,ipa.yaml
> index 38e3830512feb..8aa0f27023904 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml

[ ... ]

> @@ -191,43 +210,90 @@ properties:
> =20
>  required:
>    - compatible
> -  - iommus
>    - reg
>    - clocks
>    - interrupts
>    - interconnects
> -  - qcom,smem-states
> =20
>  allOf:
> -  # If qcom,gsi-loader is present, modem-init must not be present
> +  # IPA v2.x has no GSI and no SMP2P interrupts; the AP uses BAM DMA
> +  # channels (a separate qcom,bam-dma node) instead of GSI
>    - if:
> -      required:
> -        - qcom,gsi-loader
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8953-ipa
> +              - qcom,msm8996-ipa
>      then:
>        properties:
> +        reg:
> +          maxItems: 2
> +        reg-names:
> +          maxItems: 2
> +        interrupts:
> +          minItems: 1
> +          maxItems: 1
> +        interrupt-names:
> +          items:
> +            - const: ipa

[Severity: Medium]
Does this fail schema validation for every IPA v2.x node because the
top-level interrupts and interrupt-names properties omit minItems?

Both top-level properties define a four-entry items list without
minItems, so dtschema defaults them to minItems: 4.  Because allOf
evaluates the top-level and branch schemas together, any qcom,msm8953-ipa
or qcom,msm8996-ipa node must satisfy both minItems: 4 and maxItems: 1.

That makes every IPA v2.x node unsatisfiable under dtbs_check.  Adding
minItems: 1 to the top-level interrupts and interrupt-names properties
resolves the contradiction and makes minItems: 1 here redundant.

[ ... ]

> +        # memory-region is deliberately not disallowed: IPA v2.x uses
> +        # it for IOVA-space reservations (a reserved-memory node with
> +        # an iommu-addresses property), not for GSI firmware.

[Severity: Low]
Should the top-level memory-region description also be updated for IPA
v2.x?

Right now properties.memory-region still describes the property solely as
a reserved memory area holding firmware passed to Trust Zone for
authentication, which contradicts this new IOVA-space reservation use on
IPA v2.x.

[ ... ]

>      else:

[ ... ]

> +      properties:
> +        reg:
> +          minItems: 3
> +        reg-names:
> +          minItems: 3
> +        interrupts:
> +          minItems: 2
> +        interrupt-names:
> +          minItems: 2

[Severity: Medium]
Should the GSI else branch keep requiring the SMP2P interrupts instead of
relaxing interrupts and interrupt-names to minItems: 2?

Once top-level minItems: 1 is added, minItems: 2 here allows GSI-based DT
nodes to omit ipa-clock-query and ipa-setup-ready, regressing validation
below what the driver requires.

In drivers/net/ipa/ipa_smp2p.c, ipa_smp2p_init() unconditionally requires
ipa-clock-query for revisions newer than IPA_VERSION_2_6L (and
ipa-setup-ready when modem_init is true), failing probe if missing.

Keeping minItems: 4 here (or 3 unconditionally and 4 when the modem loads
GSI firmware) matches the driver contract and existing in-tree DT nodes.

Also, the commit message states that the second interrupt may no longer
be named "dma", but qcom,ipa.yaml never permitted a "dma" interrupt name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D12
