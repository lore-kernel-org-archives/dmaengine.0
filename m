Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734025;
	b=rCaFrCS2kwL/am5isJkkmjCkg11BQnQD7LnW2QX9dbsB2225xheF+POiMqt3AQQB5yDq
	 LXnqEHDBLfJoncahy9kXSI898lq+fnJFz60yQDryadqajSgfvdTbP4FyzEfLTIwLW+dqb
	 AV/kBNF5zz5htsgCsSaBslckSB6YG2PWhNwmHgIr4wx9TwA1BWf+An+4qOnHTS5/VRxC7
	 yqsJLwieJrv3JMCjozqrEHyX4Z995fiPVYrq8tIevHeThpYGMlE0hJOuAQ8dBsiucnBZs
	 WveRsBeH3JdtobqLLyIjl17TEPXPoXbZ1Bi+PTdvvi7jx8x1MZ59ZKMRdWK1J6YybDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RrMh3yjTRKllXg8ccJ7h09Qwpgwiz0JNYcATz+gm4oo=;
	b=4zqzTBvEABu4RpEmTNSbWqp3gjrETm0ZUup/SMy1bcf6qThAAdhPVgw+e3fWvuE83zOf
	 vcaCSE9XpGN7uq4zaJ7sDpN44yAqpNpbFVnqW47Da42nq/uA6KpzQ/WPaH1H/YVTwsLCM
	 O4xhMsjAyC50pg4/lndwHFSykDhLZznffGJHC9l/WqQ6UOGuqGQODLkp+e8NXq/I2VWbI
	 CYcv2YWjmkao+X89PCHpNd8iY8fF8Ns141CsJlRRfaPmDkOtx74IXGcXZ3JCzy0Lf9vvz
	 Ekux8b7Xdph537nVwqgGLJGvYLZ5xqrVk4jHg6KEmGsyKEqlzvX8isCvwnxBhuG4Org==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsOHuQs9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8489606A69F;
	Tue,  8 Dec 2026 12:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsOHuQs9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF8F1F00A12;
	Tue,  8 Dec 2026 12:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734025;
	bh=RrMh3yjTRKllXg8ccJ7h09Qwpgwiz0JNYcATz+gm4oo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AsOHuQs9o//fqG9bFFpb2DZQNOcNAgvjtMoOAD2A1y2NXaRtFqQWO2ckEXXhHuEPF
	 F8jJeMtz8lLb2EQqrES4uHDGHyVIKPauj5PHKu0obKAnUcOCTLZeWD0XELxvtEIagR
	 /8yfTxhGOuMBfKOKIJ/cOFlYTLSW2EgwKxd3a+cfbWVqkbZQlqGpElchG7ER+15TsR
	 JW61LLQCV8qPoTuABysRBWyYs5gSl7hO9+TRwJEEYRCfxtz9+sjbEg/QQ33l3FWnw/
	 AyWxBQ1egUlo/ua7ClrFEJUavaDpxo0Vh62uOqP8uyV9tq49PAWHKnLvHaPtjYoYjU
	 0r2R1KCaxKJQQ==
Message-ID: <sashiko-outbox-256509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/16] net: ipa: add support for IPA v2.x endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-8-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-8-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: ipa: missing v2.x tag decoding in ipa_status_extract()
- [Medium] net: ipa: wrong ENDP_STATUS write in
  ipa_endpoint_modem_exception_reset_all()
- [Medium] net: ipa: unscoped DEST_PIPE_INDEX write in
  ipa_endpoint_init_mode()
- [Medium] net: ipa: hardcoded ROUTE_FRAG_DEF_PIPE in
  ipa_endpoint_default_route_set()
- [Low] net: ipa: empty commit message body for IPA v2.x endpoint
  changes
--

commit 2025f3db8d2939a350d31756526d7501bb115f43
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add support for IPA v2.x endpoints
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
The commit message body is empty for a patch that makes substantial
changes across drivers/net/ipa/ipa_endpoint.c, including IPA v2.x status
decoding, tag filtering, and register programming differences.

It also bundles an unrelated fix in ipa_endpoint_init() for when
ipa_endpoint_max() returns 0.  Could a changelog be added explaining why
these changes are needed, and should the ipa_endpoint_init() fix be
split into its own patch?

> diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoin=
t.c
> index c07dbbc60366f..8b7c0707792cf 100644
> --- a/drivers/net/ipa/ipa_endpoint.c
> +++ b/drivers/net/ipa/ipa_endpoint.c

[ ... ]

> @@ -194,8 +225,12 @@ static u32 ipa_status_extract(struct ipa *ipa, const=
 void *data,
>  	case STATUS_TAG_HIGH16:
>  		return le32_get_bits(word[5], GENMASK(31, 16));
>  	case STATUS_SEQUENCE:
> +		if (version <=3D IPA_VERSION_2_6L)
> +			return 0;	/* Not present on IPA v2.x */
>  		return le32_get_bits(word[6], GENMASK(7, 0));
>  	case STATUS_TIME_OF_DAY:
> +		if (version <=3D IPA_VERSION_2_6L)
> +			return le32_to_cpu(word[5]);
>  		return le32_get_bits(word[6], GENMASK(31, 8));

[Severity: High]
Are STATUS_TAG_LOW32 and STATUS_TAG_HIGH16 missing IPA v2.x branches?

On IPA v2.x, STATUS_TIME_OF_DAY occupies all 32 bits of word[5], leaving
word[3][31:16] and word[4][31:0] for the 48-bit tag.  Without v2.x
branches, STATUS_TAG_LOW32 and STATUS_TAG_HIGH16 still read word[5].

In ipa_endpoint_status_tag_valid(), the IPA_COOKIE check on tag_high16
and tag_low32 >> 16 then compares STATUS_TIME_OF_DAY instead of word[4].
Pipeline sync markers will fail the check and be delivered to the modem
netdev as corrupt RX data, and matching timestamps will drop real data.

[ ... ]

> @@ -614,6 +655,14 @@ int ipa_endpoint_modem_exception_reset_all(struct ip=
a *ipa)
>  		return -EBUSY;
>  	}
> =20
> +	/* On IPA v2.x, the endpoint status register's low-order bit forces
> +	 * aggregation closed rather than enabling status.
> +	 */
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		value =3D 1;
> +		value_mask =3D 1;
> +	}
> +
>  	for_each_set_bit(endpoint_id, ipa->defined, ipa->endpoint_count) {
>  		struct ipa_endpoint *endpoint;
>  		const struct reg *reg;
> @@ -627,11 +676,12 @@ int ipa_endpoint_modem_exception_reset_all(struct i=
pa *ipa)
>  		reg =3D ipa_reg(ipa, ENDP_STATUS);
>  		offset =3D reg_n_offset(reg, endpoint_id);
> =20
> -		/* Value written is 0, and all bits are updated.  That
> -		 * means status is disabled on the endpoint, and as a
> -		 * result all other fields in the register are ignored.
> +		/* Value written is 0 (force close on IPA v2.x), and all bits
> +		 * are updated.  That means status is disabled on the endpoint,
> +		 * and as a result all other fields in the register are ignored.
>  		 */
> -		ipa_cmd_register_write_add(trans, offset, 0, ~0, false);
> +		ipa_cmd_register_write_add(trans, offset, value, value_mask,
> +					   false);
>  	}

[Severity: Medium]
Does this write enable STATUS_EN instead of disabling status on IPA v2.x?

Both reg_endp_status_fmask tables in drivers/net/ipa/reg/ipa_reg-v2.5.c
and ipa_reg-v2.6L.c define ENDP_STATUS bit 0 as STATUS_EN (matching
ipa_endpoint_status()), while aggregation force-close is in separate
registers.

During modem crash recovery, writing value =3D 1 with value_mask =3D 1 sets
STATUS_EN and leaves stale STATUS_ENDP and STATUS_LOCATION bits intact
on modem TX endpoints, the opposite of resetting exception routing.  The
comment above ipa_cmd_register_write_add() also contradicts value_mask.

[ ... ]

> @@ -917,7 +967,15 @@ static void ipa_endpoint_init_mode(struct ipa_endpoi=
nt *endpoint)
>  		val =3D reg_encode(reg, ENDP_MODE, IPA_DMA);
>  		val |=3D reg_encode(reg, DEST_PIPE_INDEX, dma_endpoint_id);
>  	} else {
> +		/* In BASIC mode DEST_PIPE_INDEX is the fallback destination
> +		 * used when no filter or routing rule matches.  Stock routes
> +		 * these to the AP LAN consumer (endpoint 2); see ipa2-lite's
> +		 * REG_IPA_EP_MODE and downstream ipa2_cfg_ep_mode().
> +		 */
> +		u32 lan_rx_id =3D ipa->name_map[IPA_ENDPOINT_AP_LAN_RX]->endpoint_id;
> +
>  		val =3D reg_encode(reg, ENDP_MODE, IPA_BASIC);
> +		val |=3D reg_encode(reg, DEST_PIPE_INDEX, lan_rx_id);
>  	}

[Severity: Medium]
Should programming DEST_PIPE_INDEX in IPA_BASIC mode be gated on
ipa->version <=3D IPA_VERSION_2_6L?

All IPA v3.1 through v5.5 register tables define DEST_PIPE_INDEX in
ENDP_INIT_MODE, so this unconditionally changes ENDP_INIT_MODE for
IPA_BASIC TX endpoints (such as IPA_ENDPOINT_AP_MODEM_TX) from 0 to
AP_LAN_RX on all existing IPA v3.1+ platforms.

[ ... ]

> @@ -1646,8 +1773,15 @@ void ipa_endpoint_default_route_set(struct ipa *ip=
a, u32 endpoint_id)
>  	val =3D reg_encode(reg, ROUTE_DEF_PIPE, endpoint_id);
>  	val |=3D reg_bit(reg, ROUTE_DEF_HDR_TABLE);
>  	/* ROUTE_DEF_HDR_OFST is 0 */
> -	val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
> -	val |=3D reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		/* Stock v2.5/2.6L: fragments go to the AP's modem TX pipe
> +		 * (4) and the default route does not retain the header.
> +		 */
> +		val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE, 4);
> +	} else {
> +		val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
> +		val |=3D reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
> +	}

[Severity: Medium]
Does hardcoding 4 for ROUTE_FRAG_DEF_PIPE break
ipa_endpoint_default_route_clear() and route fragments to a TX pipe?

ipa_endpoint_default_route_clear() calls
ipa_endpoint_default_route_set(ipa, 0) during teardown and ipa_setup()
error unwind, so ignoring endpoint_id leaves ROUTE_FRAG_DEF_PIPE set to
4 instead of clearing it to 0.

In ipa_data-v2.5.c and ipa_data-v2.6L.c, endpoint 4 is
IPA_ENDPOINT_AP_MODEM_TX (toward_ipa =3D true), which is a producer pipe
rather than an RX consumer pipe, and hardcoding a literal pipe ID
bypasses ipa->name_map across IPA v2.x SoCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D8
