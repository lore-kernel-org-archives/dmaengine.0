Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021771;
	b=Tr/iXaphpAAQ/LmN3s74BmlSqwfGCUT0FY2o3fkcCPetai0y4whdFnJViSQBhZOfBDlq
	 TzLIWh7SLCNIEWAGbEehpr9jbZ57KGkWDxG6aIgSuArYgYsjjib/f4JKRZnmzfERcZREX
	 HEiMUyP/qriTYpwysFQ46SYr0pW+l5W+oD+CNH5tkjcoMSiXgn58TiD+govn1j0aIaPBv
	 PQL1q/N+4cCIIauICKjnnfVTrQfy2OJL9iftRK4VB0QihJQFOErERqVQvIMrhRlZ4P8LF
	 1FOuP9K+xnZFHidafQQIbxm7KI25mYkt3AcBgmxYK26QY4iBY7vISwouEtfqBDZidoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wXdh3xK91uRQ5g5kjxpj95lmN47OkV30s3/NCc93998=;
	b=AskT7kxKIjyN2DyXnUNhrIkxQ3tpU2OKeG8d6+DJOvmkroBM6zj0bq1nU8JQqzSxAPbZ
	 DtkAzWnYGdKwzG1uviVxCfshXEsdZ1Ji12391EL7+cqCy7udT74GjorRQXAreEcZ8mzIb
	 hNMOEt5kLwbKmBUaTDgD3zvjVhb5mnC0cM5ZR6duAuz6jp2ivmodv2L1dNuGsjSdKirVY
	 W1jHp+IbYcNounPXA0rj6+aeInkFDQ+DbMZYbiBe8qKiS1oZw/KhSbxb/u9HCBZwQ8/9Q
	 zEeYKgnBqStxLaSQIBXN7vxd7UaVrDqyixD1AbEiIl3z+If5NK1GHRT49A9a96EbWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2xZtlR4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93A7606A327;
	Fri, 11 Dec 2026 20:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2xZtlR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297E51F01562;
	Fri, 11 Dec 2026 20:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021771;
	bh=wXdh3xK91uRQ5g5kjxpj95lmN47OkV30s3/NCc93998=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e2xZtlR4Re5lONEoKEQearaIqPbT4znUjWopsBSVjBMZLKo0QAOAqNb18/l0YKCEr
	 O6BTEtKJ9fpEGx8i0+J8hJtkEqUw0Xy+utWuTTv10EA4iw2dJTx5fHNPP8m1gV+xEH
	 QYxrY07MQEzXkEl+1NV+8OqgQfHOeA+qvUGZhctaakBuOzhA5mKQysRTZEIwctEWib
	 gJNdE5jgLIFZQ43KsJebiAm+COUg8k2d6qNqjV+rQ5YwQaQ1X9IqYPdB3ayJOp2blv
	 ubndacz0iT90R9IsXcatWEJYCkaaC7emXATHF95w5nfKaz83CHHFYbO9GKOxm9PADv
	 lq6JP4cR0RicA==
Message-ID: <sashiko-outbox-264569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 16/20] dmaengine: ti: k3-psil-am62l: Add AM62Lx PSIL
 and PDMA data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-16-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-16-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:42:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dmaengine: ti: k3-psil: u32-to-s16 truncation in
  psil_get_ep_config_by_id()
- [Low] dmaengine: ti: k3-psil: duplicated map init and loops in
  psil_get_ep_config_by_id()
- [Low] dmaengine: ti: wrong enum name PDMA_EP_PDMA_XYMF in fifo_id
  kernel-doc
--

commit b8b056bd31cbb166774dc15c821b702cb6562b09
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-psil-am62l: Add AM62Lx PSIL and PDMA data

This commit adds the AM62L PSI-L and PDMA endpoint map, introduces the
PSIL_EP_PDMA_XYMF endpoint type with a fifo_id field, and adds
psil_get_ep_config_by_id() to look up AM62L endpoints by mapped channel
ID.

> diff --git a/drivers/dma/ti/k3-psil.c b/drivers/dma/ti/k3-psil.c
> index c4b6f0df46861..e24bf30c3e062 100644
> --- a/drivers/dma/ti/k3-psil.c
> +++ b/drivers/dma/ti/k3-psil.c

[ ... ]

> @@ -71,12 +99,71 @@ struct psil_endpoint_config *psil_get_ep_config(u32 t=
hread_id)
>  }
>  EXPORT_SYMBOL_GPL(psil_get_ep_config);
> =20
> +struct psil_endpoint_config *psil_get_ep_config_by_id(u32 channel_id,
> +						       bool is_pktdma,
> +						       u32 *thread_id,
> +						       bool *dev_to_mem)
> +{
> +	int i;
> +
> +	mutex_lock(&ep_map_mutex);
> +	if (!soc_ep_map) {
> +		const struct soc_device_attribute *soc;
> +
> +		soc =3D soc_device_match(k3_soc_devices);
> +		if (soc) {
> +			soc_ep_map =3D soc->data;
> +		} else {
> +			pr_err("PSIL: No compatible machine found for map\n");
> +			mutex_unlock(&ep_map_mutex);
> +			return ERR_PTR(-ENOTSUPP);
> +		}
> +	}

[Severity: Low]
Could the lazy soc_ep_map initialization be factored into a small helper
shared with psil_get_ep_config()?  This duplicates the lookup block from
psil_get_ep_config() while omitting its pr_debug() log of the selected
SoC map.  The src and dst loops below also duplicate the same search
logic and could share a helper over a psil_ep array.

> +
> +	if (soc_ep_map->src) {
> +		for (i =3D 0; i < soc_ep_map->src_count; i++) {
> +			struct psil_ep *ep =3D &soc_ep_map->src[i];
> +
> +			if (ep->ep_config.mapped_channel_id !=3D (s16)channel_id)
> +				continue;
> +			if ((bool)ep->ep_config.pkt_mode !=3D is_pktdma)
> +				continue;
> +			*thread_id =3D ep->thread_id;
> +			*dev_to_mem =3D true;
> +			mutex_unlock(&ep_map_mutex);
> +			return &ep->ep_config;
> +		}
> +	}
> +
> +	if (soc_ep_map->dst) {
> +		for (i =3D 0; i < soc_ep_map->dst_count; i++) {
> +			struct psil_ep *ep =3D &soc_ep_map->dst[i];
> +
> +			if (ep->ep_config.mapped_channel_id !=3D (s16)channel_id)
> +				continue;

[Severity: Low]
Can casting u32 channel_id to s16 here cause out-of-range channel IDs to
alias unrelated endpoints?

psil_set_new_ep_config() passes the raw 32-bit dma_spec.args[] cell from
the device tree straight into psil_get_ep_config_by_id().  Truncating to
s16 drops the upper 16 bits and sign-wraps values >=3D 0x8000, so an
invalid ID like 0x10000 matches channel 0 instead of returning -ENOENT.

In psil_set_new_ep_config(), that false match overwrites an unrelated
endpoint's configuration.  Rejecting channel_id > S16_MAX up front (or
checking mapped_channel_id < 0 and comparing as u32) avoids this.

[ ... ]

> diff --git a/include/linux/dma/k3-psil.h b/include/linux/dma/k3-psil.h
> index 5f106d852f1cf..8b3bf4f2db9ac 100644
> --- a/include/linux/dma/k3-psil.h
> +++ b/include/linux/dma/k3-psil.h

[ ... ]

> @@ -59,6 +61,8 @@ enum psil_endpoint_type {
>   *			use flow_id =3D=3D chan_id
>   * @default_flow_id:	PKDMA default (r)flow index of mapped channel.
>   *			Must be within the flow range of the mapped channel.
> + * @fifo_id:		selectable FIFO id, only valid for PDMA_EP_PDMA_XYMF
> + *			endpoints.
>   */

[Severity: Low]
This references PDMA_EP_PDMA_XYMF, which does not exist; the enum value
added above is PSIL_EP_PDMA_XYMF.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D16
