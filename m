Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024407;
	b=PLeGFWOf2cT7MaN65BiVZf38fpuDCR5T1bAwa18whAp2Xk/HU2oaCfv/5TX8iz91u9+y
	 a9rzsh5tPtc3ZhSY1fZU8hm7fJvGQZUgK6YryymprfkE+n8BD+rSudNbV16z38MxN66qZ
	 9h1ADVGOq7v3jbjBlX8re90T0T1Hw7DI3cJmdtj5aazXzeFdlGHLlK10RaiUKg+DuyW6N
	 GKd9oz9Go8uFoaB6CGiLSysF+s0YBZKA6993LH6KpoH7HhBM28J7V4YdM5BCiPVLQG29O
	 aqGm/AWdM43smaGGQ5xIKjcr4RHNzysIOPuSehpAMJ1unC7XxcXYdGP6blnycwnAlTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X5QqbUP7V7kgRrj5Z3oX3iu+cp1fGHD4uhNwSDlYvoY=;
	b=Qw+0XcnHpPxXrE4vkq2SlmzJMFenrgqBY1PustZbHTu9Q8n8OA3rIA4IqdPRQBAafqSg
	 M3/au6EiQEDEjzGs5wXZ+xwpZSPZFzhdPbGsb4k2HVfiZaJ4HCoOa/TC3i4sywkptbE+N
	 DoO0/us/WsnFy9+oG03zRVGeKQOX9U8QPZ7fQjIW8BmRlue0JTYrJX1FLeIoxBDHiKz4N
	 jNt0lBmtNcEj4EcBo7Bzuvd6IFdUGFbkDTnIuRVIdSeFOBCHlnYfNG+jDdADsQPkkj8tM
	 r92P+hG9WR7t4wQBBtuhkSXcaHCJyoTvlLjpmpWmlrw7J9RFktX4noSMtDcaB+5P1pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcVpOkXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC42606A325;
	Fri, 11 Dec 2026 21:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcVpOkXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0281F01562;
	Fri, 11 Dec 2026 21:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024406;
	bh=X5QqbUP7V7kgRrj5Z3oX3iu+cp1fGHD4uhNwSDlYvoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcVpOkXxZ/E0fwkOOPsO6yjVxlnN2Mm5BUyVNGeduR4cQHZJkIGcP2B9XFypWGBgB
	 GybUXNsWxTxgTHRqYfgKqlPAQAyJrvpfh79u/Sa/KtcGwaU8ik2Xp1G6CABvDjjN18
	 a9ZKuEFECaxBjl+NGf2dvDgy+sX+uFwZiqglApPngskDelNW5qLfSDmZQFKc6ZXjMi
	 yWDzYxqt875thZOOojcBRO7cskI/mGzdxGCE3k8dsyTvQG/Pqh4MijdIo0+xniFAtO
	 9y3xE/CiORr5CVQqS/YkvRKllrqMUAGOPSYFhAmFlz0YUrIsx7XlkKKhWfazB9+J2+
	 U9+hxk6Luoixw==
Message-ID: <sashiko-outbox-264630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/14] net: ipa: add support for IPA v2.x endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-7-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-7-262afa3b27bc@mainlining.org>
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
Date: Fri, 11 Dec 2026 21:26:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: ipa: swapped v2.x tag decoding in ipa_status_extract()
- [Medium] net: ipa: TX pipe used for ROUTE_FRAG_DEF_PIPE on v2.x
--

commit 4f12004e2ee722789d61c42095cb44bbb8c28cbe
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x endpoints

This commit adds IPA v2.x support to the endpoint status decoder,
register programming, aggregation handling, and filter map setup in
ipa_endpoint.c, and fixes the zero-maximum check in ipa_endpoint_init().

> diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoin=
t.c
> index eff6d9770de64..51817b92cf703 100644
> --- a/drivers/net/ipa/ipa_endpoint.c
> +++ b/drivers/net/ipa/ipa_endpoint.c
> @@ -156,46 +163,81 @@ static u32 ipa_status_extract(struct ipa *ipa, cons=
t void *data,

[ ... ]

>  	case STATUS_TAG_LOW32:
> +		/* IPA v2.x: word 5 is the full 32-bit time of day, and the
> +		 * 48-bit tag is in word 3 bits 16-31 (high) and word 4 (low).
> +		 */
> +		if (version <=3D IPA_VERSION_2_6L)
> +			return le32_to_cpu(word[4]);
>  		return le32_get_bits(word[4], GENMASK(31, 16)) |
>  			(le32_get_bits(word[5], GENMASK(15, 0)) << 16);
>  	case STATUS_TAG_HIGH16:
> +		if (version <=3D IPA_VERSION_2_6L)
> +			return le32_get_bits(word[3], GENMASK(31, 16));
>  		return le32_get_bits(word[5], GENMASK(31, 16));

[Severity: High]
Are STATUS_TAG_LOW32 and STATUS_TAG_HIGH16 swapped for IPA v2.x?

On IPA v2.x, the 48-bit tag sits one word earlier than on v3+: word[3]
bits 31:16 hold tag_f_1 (low 16 bits) and word[4] holds tag_f_2 (high 32
bits), matching IPA_IP_PACKET_TAG_FMASK_V2 in ipa_cmd.c.  Here those two
fields are swapped.

In ipa_endpoint_status_tag_valid(), the check compares tag_high16 to
(IPA_COOKIE >> 16) and (tag_low32 >> 16) to (IPA_COOKIE & 0xffff).  With
the swapped fields, a pipeline sync status carrying IPA_COOKIE in word[4]
from a non-command endpoint never matches and is delivered as RX data.

Mirroring the v3+ split one word earlier (combining word[3] bits 31:16
with word[4] bits 15:0 shifted left by 16 for STATUS_TAG_LOW32, and
word[4] bits 31:16 for STATUS_TAG_HIGH16) would match the hardware layout.

[ ... ]

> @@ -1665,8 +1797,19 @@ void ipa_endpoint_default_route_set(struct ipa *ip=
a, u32 endpoint_id)
>  	val =3D reg_encode(reg, ROUTE_DEF_PIPE, endpoint_id);
>  	val |=3D reg_bit(reg, ROUTE_DEF_HDR_TABLE);
>  	/* ROUTE_DEF_HDR_OFST is 0 */
> -	val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
> -	val |=3D reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		/* Stock v2.5/2.6L: fragments go to the AP's modem TX pipe
> +		 * and the default route does not retain the header.
> +		 * ipa_endpoint_default_route_clear() passes endpoint_id 0,
> +		 * which also clears the fragment pipe.
> +		 */
> +		if (endpoint_id)
> +			val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE,
> +					  ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id);
> +	} else {
> +		val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
> +		val |=3D reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
> +	}

[Severity: Medium]
Can ROUTE_FRAG_DEF_PIPE target IPA_ENDPOINT_AP_MODEM_TX?

IPA_ENDPOINT_AP_MODEM_TX is an AP-to-IPA TX producer pipe (toward_ipa is
true, configured as DMA_MEM_TO_DEV in bam.c), whereas ROUTE_FRAG_DEF_PIPE
selects a destination consumer pipe for IPA output.

Because IPA pipes are unidirectional, unmatched IP fragments routed here
will be misrouted or dropped.  This should target an RX consumer endpoint
such as endpoint_id (IPA_ENDPOINT_AP_LAN_RX) or IPA_ENDPOINT_AP_MODEM_RX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D7
