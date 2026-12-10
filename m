Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886876;
	b=SGpaDZFlQI0V4jmkWxA2PQO8mMmZfuaXCLGQPL6lyoS1n41Xz7UZuccedRXAUcmHRRw2
	 0HvZQt8V9NjN4ZuFRYe++aKegC2ETQM0gRlgtJRAcQxyTDSbt7mdOXFf0uUYSt8SegQlh
	 f9t24BphpCxUvl11aiCpdibgOQYDAIa99mN/j/fbkv2C4VdWUWDSwHwOe16uO4vZywkxS
	 nJ+83f8gKH2A9RPSxsGKvE2tLV8o/kDaX9eJY4CoSlNzprU7SDuJ+wdEwX6iOTsU0+WSj
	 Icu2tRk6aLwIbMaLVx/fYG808dFoUwp0YrSD8w3IRA5dd9OZZrM1eSiH4OqD65lDXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CGaove4C1yJPMjBGUVJHSKWiYgEuowEhISkFY+yGzZE=;
	b=vzKoR46dxdOClzrflz/+aQPmHdKb8ovKhhhEW6/bhsqmInlc0SLvxVsnsPsOEtbx6Edw
	 AKzJLs19d7tVu+1vqFzC3tWK/yCraP+ZBUpfuwyLO5CiBo1YlMm4ksFYaTktFVpWOBwC4
	 MM+6m+X5LlClb/uQAZ8mAo3KonGummq7CBBEhsHnv1JxcLhJHEVRjPTBZW7v1HskUXH4D
	 h6W/5auEAbSm6VIvq0d9KJg5q7txiYsBuwHuttRNUdxoIOqiNZjH6M93RbPxgHWm6Txtu
	 JPotKOo07SH04/dL58F4C+uPm0pSM/FSIKQjTKKcDRakd9ejlIXgP8HC+IcXTOn1ZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7UdIa38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B27606A31D;
	Thu, 10 Dec 2026 07:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7UdIa38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37A2A1F0092B;
	Thu, 10 Dec 2026 07:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886875;
	bh=CGaove4C1yJPMjBGUVJHSKWiYgEuowEhISkFY+yGzZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a7UdIa38oHbW4ZzzeMLp1gtw4q6juLr1EGMN7ORA1glN952a/o5V/hDoWPAuzajyd
	 QGgJj+XAKUTvTgk/ey6pBkH4GwChDN4bmT6BmD/0j1FevSndgPML7kbXHu/tCV4vLa
	 ZHXhH1xv+hHdbzSAoRSOg7aCBSk/p9jc13RfGFFlLM1v/sW6+WLijZeUGi6t1KSI4I
	 l0ucCyCtUQfGah+2bssGP4gWmBzpx9LkF/eDKgRa6jWUq/48mCSza//GEiQQNJO8OW
	 0r8rLOXifzs01r6QN+i5OqSWxA0xCBL5v67NcoOGw0f/ftb8n/aX08MZSceQVmWqT2
	 v6xGJNCk9zxjw==
Message-ID: <sashiko-outbox-260388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: dma: snps,dw-axi-dmac: add
 snps,axi-dma-2.03a
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baineng Shou" <shoubaineng@gmail.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210065513.429109-2-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
 <20261210065513.429109-2-shoubaineng@gmail.com>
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
Date: Thu, 10 Dec 2026 07:14:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: dma: snps,axi-dma-2.03a omits 1.01a fallback and
  SoC pairing
- [Low] dt-bindings: dma: snps,axi-dma-2.03a relies on wrong 1.01a
  CHx_CFG claim
--

commit 523bb76df6ec896b0354609aab9495790d3b1f20
Author: Baineng Shou <shoubaineng@gmail.com>

dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-dma-2.03a

This commit adds the snps,axi-dma-2.03a compatible string to the
Synopsys DW AXI DMA controller Devicetree binding.

> Add the snps,axi-dma-2.03a compatible for the 2.03a IP, which carries
> the CHx_CFG SRC/DST_OSR_LMT fields absent from the 1.01a register map.

[Severity: Low]
Is the claim that 1.01a lacks the CHx_CFG SRC/DST_OSR_LMT fields
accurate?

Synopsys DW_axi_dmac 1.01a hardware, such as the Canaan K210 in
arch/riscv/boot/dts/canaan/k210.dtsi, already implements SRC_OSR_LMT
(bits 58:55) and DST_OSR_LMT (bits 62:59) in CHx_CFG; dw-axi-dmac.h
simply stopped defining CH_CFG_H fields at CH_CFG_H_PRIORITY.

In addition, drivers/dma/dw-axi-dmac/dw-axi-dmac.h defines DMAC_COMPVER
at offset 0x008.  Can IP version differences be discovered at runtime
instead of adding a new standalone generic compatible string?

> diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml =
b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> index bfd6d67a98e62..c9af4d3e00c47 100644
> --- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> +++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> @@ -41,6 +41,7 @@ properties:
>      oneOf:
>        - enum:
>            - snps,axi-dma-1.01a
> +          - snps,axi-dma-2.03a
>            - intel,kmb-axi-dma
>            - starfive,jh7110-axi-dma
>            - starfive,jh8100-axi-dma

[Severity: Medium]
Does adding snps,axi-dma-2.03a only to the single-string enum branch
prevent using snps,axi-dma-1.01a as a fallback or pairing it with a
SoC-specific compatible?

2.03a is a backwards-compatible superset of 1.01a (commit "dmaengine:
dw-axi-dmac: configure memcpy outstanding requests" only raises the
CHx_CFG OSR limits on memcpy), so a DTB with standalone
snps,axi-dma-2.03a will not bind on older kernels.

Meanwhile, a DTB that lists snps,axi-dma-1.01a as a fallback or pairs a
SoC-specific compatible with snps,axi-dma-2.03a fails dt_binding_check
because the multi-string items branch only permits three hardcoded SoC
compatibles with snps,axi-dma-1.01a.

Should snps,axi-dma-2.03a instead be allowed with a snps,axi-dma-1.01a
fallback and SoC-specific compatible pairing, similar to
Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210065513.4291=
09-1-shoubaineng@gmail.com?part=3D1
