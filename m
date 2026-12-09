Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841014;
	b=r/3z6J8SO220g61GtBWuPAEJSty4d2roFuye1h3ue283J+3Iooo9Nicv9aNR5YXi4h0p
	 X8nYU1p1XYa4oti5111t8bz1TI7mA3rwtAIRmDWuhXg9in50hP7Bkqwn5XK6MnyzlAPGh
	 tUZnKuHfEpbi0gP0dQk3IfIj+WAPMmYG7JV8kEMcc0z1nKD5mBhxQInPYYv5zJpU24jfn
	 jvekFMb1xlRLEdNu8w1LFb08C7bFBsea2yg1fm8/q7ucSGcc1qJGQTGGVHRHzHah/qH8Q
	 BQWfL7wCJkwBIHTytjJyR+zf2jI119gZceNMRXBZao/FnRssbqnT9T/DR30GY9oTD+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841014;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pGWMqP8kmP2eWA79NviTyoF3Ajz4dOj1Nenptl77Dak=;
	b=1b2P8puGcWzwfnKd2aAI56buqA6iZPr20F0ghOexk0JobtfcKnwfUXd5ScRFwD0k8lfl
	 oqq8hl85yLzFrBMUmv5+9+FEGp+o2RRHzKSxAUPTm0CIZLKSe79VlPNNJbr/rE8kTJ0Ol
	 PQXdk/jnaInBLtyQhvO2s7Oxm2t8hxDDKeJdkbwA3ikTDU+C2TfWDrWU9dytb8O7KHn2T
	 NmQgXV6nQm8VwjjLJkbyIQBFc+k/nGy4VQi5p3Yfvb0kAxDwvFikTcUKF3aYhh7qxfPZE
	 QyZE9/V56XS7BoJPh1ts0JofxR3NyUqavnYMVCUOuv3UifetCTW9E+P/Fipd3mp77Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdfAPOqg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541D7606A31A;
	Wed,  9 Dec 2026 18:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdfAPOqg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECA5D1F0092B;
	Wed,  9 Dec 2026 18:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841013;
	bh=pGWMqP8kmP2eWA79NviTyoF3Ajz4dOj1Nenptl77Dak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cdfAPOqgt4K6cwKCqeo8lSbY1MGRMY5NlY9XSxnKlzddBjREOoXOIyUiobQAhQuHs
	 2P2M3BWJe5ppJlVaRvsTTSl+KKhcXXTG17zG2UdycHdlnnVQ7mU1qShkkBq5Yh45Wr
	 o4RdYv9liHP8OhRjeKOFV6JnlR/vBGjjlvidx/xFtnd3LlpQlLVNA9Vffs/MDm+fSD
	 fLplQF+i/u8pystoaQBAQ+L/KN7CDvrBw9G9/0L45ZMUITQUYLcDrF9umkrGkfR2jq
	 uWz9hjbbwzYnJ7CzzWZ4ZA9T8ceiLRvc4lsMjOaROtbj/VwtuFGHEG/4FTh/dP8BcL
	 2yV40MyohhfmA==
Date: Wed, 9 Dec 2026 18:30:10 +0000
From: Conor Dooley <conor@kernel.org>
To: Baineng Shou <shoubaineng@gmail.com>
Cc: vkoul@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: dma: snps,dw-axi-dmac: add
 snps,axi-max-outstanding-requests
Message-ID: <20261209-mankind-unbutton-542e46eb2b18@spud>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
 <20261209024535.1817372-2-shoubaineng@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="p8piFhyE89vSc1s1"
Content-Disposition: inline
In-Reply-To: <20261209024535.1817372-2-shoubaineng@gmail.com>

--p8piFhyE89vSc1s1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 10:45:34AM +0800, Baineng Shou wrote:
> Add the snps,axi-max-outstanding-requests property (1..16) controlling
> the CHx_CFG SRC/DST_OSR_LMT fields for memory-to-memory transfers.
>=20
> The generic "snps,axi-dma-1.01a" compatible is shared by several SoCs
> whose integrations differ (DMAX_MSTIF(i)_OSR_LMT delivery options, the
> interconnect and DRAM controller behind the manager ports), so the safe
> and optimal limit varies between instances of the same compatible and
> cannot be hard-coded per compatible. This mirrors the existing

Then it sounds like these different integrations should in fact have
different compatibles and not just use the generic one, so that it can
be determined from the specific compatible. Integration differences are
one of the main reasons we have specific compatibles after all...

pw-bot: changes-requested

Thanks,
Conor.

> snps,axi-max-burst-len property, which is the same class of integration
> parameter.
>=20
> Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
> ---
>  .../devicetree/bindings/dma/snps,dw-axi-dmac.yaml     | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml =
b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> index bfd6d67a98e6..2bfe7f3041d3 100644
> --- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> +++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> @@ -134,6 +134,16 @@ properties:
>      minimum: 1
>      maximum: 256
> =20
> +  snps,axi-max-outstanding-requests:
> +    description:
> +      Maximum number of outstanding AXI read requests and write requests=
 per
> +      channel for memory-to-memory transfers. The same limit applies to =
both
> +      directions and all channels. Peripheral transfers retain a limit o=
f one.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    minimum: 1
> +    maximum: 16
> +    default: 1
> +
>  required:
>    - compatible
>    - reg
> @@ -187,4 +197,5 @@ examples:
>          snps,block-size =3D <4096 4096 4096 4096>;
>          snps,priority =3D <0 1 2 3>;
>          snps,axi-max-burst-len =3D <16>;
> +        snps,axi-max-outstanding-requests =3D <8>;
>      };
> --=20
> 2.34.1
>=20

--p8piFhyE89vSc1s1
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmeMQAKCRB4tDGHoIJi
0hCAAQCR1Q+cR4IXY65Y9XTmvXP+9k+sL/+0jRD8e65urIqX6wEA5C8sXoy/lg/l
hlvb5pPvqfQSL3gg9Jq5hLfUvzEObwA=
=ppLk
-----END PGP SIGNATURE-----

--p8piFhyE89vSc1s1--
