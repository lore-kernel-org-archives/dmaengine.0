Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602270;
	b=RpcYnZ6mXPS+AHQ1yBMyLy8sd/AMY3ccUeiVnTzKa+2kEhjcOFb98mQ3hp6C/aoAvan4
	 8pbGKHcKp7t8MxKHPf5zWVZ7Ht6x83hHClgmuRH6lIyFoAimSSNwacGUffkjENBf0TdAn
	 lW+atXAWWjNcTGqX17NvccUuzc75FDjLcEjWq4XFHjQxZa65gUswoVRr+Omz2ahP9uTXV
	 kyeo4h7FN91prJ0Rcuza9d741FVHS1RjlP4/Q6j4AuWkHgNodDmyyfXC+9ZbkUq0tpyxc
	 B6I2NJP5KTDu/Zbgzty+SmrT9pxPJZqeoqViNG3BXphbY+RN5qNS7MNuA+4iOuT16Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/GlnmYtIcHc/qgz/Zo8ef61OQeahzG1T2aM1sMGGytI=;
	b=DpuSTv8kIQSb+FJdlggLLvHdcLozzw9S3mtBf/4YTVRWUPDG9zYAXdTRilVPYgdeo3yl
	 h1C2FXFV7G+YtFkKO1ZILwQCb1Q9UFxUXwXqQlhIgi7DMuoi8D1BYFSkJwBnhinRMp2OD
	 yEPRYk7sJwV+R+qXjzXRZ17X1G3CFGH2Zvl4QK1xKPN1c/UE8HCezp/U6hP8ovKJiEMCf
	 6N7mWuhCMPL0PkG9Zgowvv6epsCmWGiyCGbZgkzrU9EpraAbVxUo9DR58Jz4CWFaxRMnM
	 6jcYQAI8gSyK+lW2JYIKJfiqr7kgIYruK13nJbIL3NxOXpIgQlmKPMyFRp36JfrJjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JW6EJkLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C92606A32E;
	Fri, 18 Dec 2026 13:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JW6EJkLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2677E1F000DB;
	Fri, 18 Dec 2026 13:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602269;
	bh=/GlnmYtIcHc/qgz/Zo8ef61OQeahzG1T2aM1sMGGytI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JW6EJkLFkrw13vm5Hk0CRu6XPjhMd4pBj4l48Lz0VXFsp2cZX7POtprQQiXgogqqv
	 MLFlHwPg4O7PPpBz2VO2fikMzMBcXbC1EahA1O/naeuQdaQ0rqkrezJhRMazYT4JmL
	 nC6QfjP39Wfa7dC0UDICabfeTEoGWa03+M0xekPRRRdXaXMccU1WN3BRujChojT3tp
	 PyXRjiGxH2z74iPG3LsQdvTlL+D03UdUe87CYHPKrhUDTCjQvTJmoYwwN9owy/qked
	 jBuq1XVNtLQWuQm6fDZBCWxB0NWyT60AhKj2poNGLRbFrgiceGSeMXaj1qrYw5Uomf
	 IHDkeG7awflkA==
Message-ID: <sashiko-outbox-277824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
 <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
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
Date: Fri, 18 Dec 2026 13:57:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sc7180: missing qup-memory interconnect on
  SPI DMA nodes
--

commit 24b4901feb397ed5c4a9c16c59b3f540ab42009c
Author: Vitalii Skorkin <nikroks@mainlining.org>

arm64: dts: qcom: sc7180: Add GPI DMA

This commit adds the gpi_dma0 and gpi_dma1 controller nodes to the SC7180
device tree and wires their DMA channels to the GENI I2C and SPI nodes.

> diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/q=
com/sc7180.dtsi
> index 29e345a6a13fa..3019e5f53e91d 100644
> --- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi

[ ... ]

> @@ -928,6 +951,9 @@ spi0: spi@880000 {
>  				interconnects =3D <&qup_virt MASTER_QUP_CORE_0 0 &qup_virt SLAVE_QUP=
_CORE_0 0>,
>  						<&gem_noc MASTER_APPSS_PROC 0 &config_noc SLAVE_QUP_0 0>;
>  				interconnect-names =3D "qup-core", "qup-config";
> +				dmas =3D <&gpi_dma0 0 0 QCOM_GPI_SPI>,
> +				       <&gpi_dma0 1 0 QCOM_GPI_SPI>;
> +				dma-names =3D "tx", "rx";
>  				status =3D "disabled";
>  			};

[Severity: Medium]
Should the SPI nodes also declare the qup-memory interconnect path now that
they are wired for GPI DMA?

spi_geni_probe() relies on geni_se_resources_init() -> geni_icc_get() to vo=
te
on the QUP-to-DDR path, and neither the GPI DMA driver nor the parent geniq=
up
wrapper votes on it.  Without qup-memory in DT, GENI_TO_DDR stays NULL and
SPI DMA transfers place no AggreNoC bandwidth vote.

On SC7180, both aggre1_noc (bcm_sn7) and aggre2_noc (bcm_sn9) have
keepalive =3D false and use icc_sync_state().  Once sync_state completes and
other masters on the same AggreNoC are idle, RPMh votes the bus down to zer=
o,
risking bus clock gating and SPI DMA stalls or timeouts.

Adding qup-memory to spi0, spi1, spi3, and spi5 (<&aggre1_noc MASTER_QUP_0 0
&mc_virt SLAVE_EBI1 0>) and to spi6, spi8, spi10, and spi11 (<&aggre2_noc
MASTER_QUP_1 0 &mc_virt SLAVE_EBI1 0>), matching the sibling I2C nodes, wou=
ld
keep the DDR path voted during SPI DMA transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-sc7180-gpi=
-dma-v2-0-60700ae295c5@gmail.com?part=3D2
