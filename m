Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024404;
	b=0c5QreVMw44t//kEG2GnqGFEj7q4DUZke0e0Bu/o2e76unLNKYf+1+enFHLxwMvcpd0B
	 bL92MmzY5r8c3KUDGS2/QmIMj0vUrIXNdjPDSBSFfuHXMlh8dQ2nQWZqQb7XrWLhbjr+c
	 kyyv5OrYpCj+kthDDh5ipv0HpSjeg8HzjUaut+pkDm5jj1q6/ZFmfQaZMnT6lqqNp/28p
	 3f1tZLl6Jn5xRQsJtYnn2geStQIMCTiYae5THYnApaXERon8pXtN0zlY9CO5KTHYMfoal
	 DFvYF8+x9FJ4QUenKso8xlO07nTtkvlhL4HnpGoglfFnbOHzew/m+0z7pRywqFucjJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EAwTZjCJ1NWlSyEOFLgdQKN+v7Fj0gdTH0nalTNvwnw=;
	b=JaUwXxKD3ADWFnNlEDmf5JNIc4G/ktdblD64K/DX7L49SPF1ADldDdYGz/28Om9ZqjyH
	 Rn6suz5gS+M8AXrJqi97qpvqf4Bp9kvBp/xIvuwOrxJYli5WSxWrBRPmj1H+Jxd/wJ1NO
	 vFUKNKS6QwRmovFQ//6Cgi23nZoAxkZQ73oFwyPyIFAR2pUgRiVRfqygtNlX7yVEzXvuF
	 BLptNPBPc7L80/Wecr4UxNrr6T5kFOTfa23/w6KY8ZlLJfGKAnE2rhVSi8cCCdZP5jmXv
	 aTnNBMmnFNYlD4IcBk/lfmqGc88SSgWH21az3eX/XWEERyASK60HlCH7bEQ0UNWTC2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Peve5KhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59FF606A336;
	Fri, 11 Dec 2026 21:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Peve5KhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C25A1F01566;
	Fri, 11 Dec 2026 21:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024403;
	bh=EAwTZjCJ1NWlSyEOFLgdQKN+v7Fj0gdTH0nalTNvwnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Peve5KhD6vsxnE32EXfhZu6AwEeYKGy8tp9wdq32fezgehu7Er5K69l5HH0gmkK5P
	 8TisJgUbz4eyNKFX72U+VbWHKcJ1+Ji3MJjtzkjYZhhBu+X74Ghm8evzGr48xU0hvL
	 Num8qLlWvLMtJK+NKgQ50LDxGPzgRwz4TZ5OprLG+4acAgtnQn3Yfp3k6l5mYFplQR
	 0igS8cvfg1rwmTCM9WtedAH0vxNhnpmkENwpoAteAG3KJrKQKVQenMZkqIzzLHJ+pK
	 c1Xhra8HYK36qBmbn59Uouz8Nwys2wqi0saSwX3Y9VJm4SgoQ6Igj65gFBk6dsrJ3+
	 2EoXnab/kLabg==
Message-ID: <sashiko-outbox-264627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/14] dmaengine: qcom: bam_dma: add a runtime
 configuration API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-4-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-4-262afa3b27bc@mainlining.org>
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
Date: Fri, 11 Dec 2026 21:26:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dmaengine: qcom: bam_dma: missing disabled stubs in
  qcom_bam_dma.h
- [Low] dmaengine: qcom: bam_dma: missing BAM_CNFG_BITS macros in public
  config API
--

commit f00e49c1948b647402493b00a853db6d81eade45
Author: Nickolay Goppen <setotau@mainlining.org>

dmaengine: qcom: bam_dma: add a runtime configuration API

This commit adds bam_dma_set_config() so DMA clients can override BAM
register workarounds, thresholds, and RX interrupt descriptor mode at
runtime, and exports bam_dma_poll() for polling descriptor completions.

> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_ba=
m_dma.h
> index 97e136a8d59a4..e16a921a1ad0d 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h
> @@ -10,6 +10,37 @@
>  #include <linux/bits.h>
>  #include <linux/dmaengine.h>
> =20
> +struct dma_chan;
> +struct dma_device;
> +
> +void bam_dma_poll(struct dma_chan *chan);
> +
> +/*
> + * BAM_CTRL workaround bits, for clients that configure a BAM instance at
> + * runtime via bam_dma_set_config().
> + */
> +#define BAM_DMA_CTRL_LOCAL_CLK_GATING	   (BIT(17) | BIT(18))
> +#define BAM_DMA_CTRL_CACHE_MISS_ERR_RESP	   BIT(19)
> +#define BAM_DMA_CTRL_MESS_ONLY_CANCEL_WB	   BIT(20)
> +
> +/*
> + * Runtime configuration for a BAM instance.  A DMA client that needs a
> + * non-default hardware configuration fills this in and hands it to
> + * bam_dma_set_config() before queuing transfers; the engine applies the
> + * values as given and stays agnostic of which client it serves.  Fields
> + * left at zero keep the engine or hardware defaults.
> + */
> +struct bam_dma_config {
> +	u32 ctrl_clr;		/* bits to clear from BAM_CTRL workaround field */
> +	u32 cnfg_bits;		/* BAM_CNFG_BITS value (0 =3D engine default) */
> +	u32 desc_threshold;	/* BAM_DESC_CNT_TRSHLD (0 =3D engine default) */
> +	u32 event_threshold;	/* per-pipe BAM_P_EVNT_GEN_TRSHLD (0 =3D hw defaul=
t) */
> +	bool rx_int_desc;	/* RX pipes use interrupt descriptors, not EOT */
> +};

[Severity: Low]
Should the BAM_CNFG_BITS bit definitions also be exported in this header?

ctrl_clr has the BAM_DMA_CTRL_* macros defined above, while all of the
BAM_CNFG_BITS bits (such as BAM_FULL_PIPE) stay private in
drivers/dma/qcom/bam_dma.c.  Without them, callers of bam_dma_set_config()
have to hardcode raw register literals like 0xfffff7ff in commit "net: ipa:
add support for using BAM as a DMA transport".

> +
> +int bam_dma_set_config(struct dma_device *dma_dev,
> +		       const struct bam_dma_config *config);

[Severity: Low]
Should bam_dma_poll() and bam_dma_set_config() have
IS_ENABLED(CONFIG_QCOM_BAM_DMA) fallback stubs?

Because QCOM_BAM_DMA depends on ARCH_QCOM || (COMPILE_TEST && OF && ARM),
omitting stubs forces commit "net: ipa: add support for using BAM as a DMA
transport" to add a hard dependency on QCOM_BAM_DMA to QCOM_IPA instead of
QCOM_BAM_DMA || QCOM_BAM_DMA=3Dn.  That drops QCOM_IPA from non-ARM
COMPILE_TEST builds and prevents building QCOM_IPA without QCOM_BAM_DMA on
GSI-only platforms.

Providing a no-op stub for bam_dma_poll() and an -ENODEV or -EOPNOTSUPP
stub for bam_dma_set_config() when CONFIG_QCOM_BAM_DMA is disabled would
let clients keep an optional dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D4
