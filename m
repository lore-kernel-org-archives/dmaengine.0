Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405483;
	b=EiHlOL9OybV+QDezIapOfZ04UTO5qW4WYO8mR6yA4OK3SuD9mXOU3oG0+1IF0JI6JQL9
	 GuFmcnyz3yb418afdzWTP7UBCjcii1D4U8ItVS1OCu7Py/Jozv2GR7Hg2KIcnTWzJ+nEb
	 Zzdm7YlFlR7VwC34ZnnodR0mgfKrGAwDSsuamConscJgIcRIc8gfKnRgl4dmDVvzm9dax
	 dKulybWxPhZdLDZmeE5zKQi8FkrENCHjyZ7nHbSMTA/BOuxMkou88yedBq9tIu8AfV4DX
	 eblMDH4eOAQO83kmX59nF1p4C+8iYg1Mkxu1uFSoipbjJahr6m83SQim7CjRCzyAuZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P9YnufW1BP2fvBE4Y3H3cn7ddy1JTXtTxAwmYzYCDmc=;
	b=ZZB6H+sJD/PLmv8ArWsZNYtmsHQDTu122gk1J9DTOB9AwZNhsnzxtJbOGw+cNrG1TzgW
	 BnTD8njJEv6Xmqn0cU4nWsGgkbarWDulXy695b6wWy1yR7dhYhYk3n2eKLoeAa69hUWiQ
	 o0okUb7VWe9iESGY4FW4VCD4ceVWAgu6E6dEZyObPja2E5VQmYCHJwdw2C5QZAEpDxyay
	 OiRR4SNRZraxLdcy0Aus2vf+3Y14fLvAF1vwKhsnhqPWt/LtWEIolHh9hO/uY10y92gFh
	 MRp93pgYlgpw8zpDhooaJF2baKdK4MuySfGSAa9Q9c3PVggWEN48ip9xTsUQljmmz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJGxhagB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65997606A682
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 07:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJGxhagB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F9B1F01572;
	Wed, 16 Dec 2026 07:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797405483;
	bh=P9YnufW1BP2fvBE4Y3H3cn7ddy1JTXtTxAwmYzYCDmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bJGxhagBWKRy/WpeJLt1oUksizWLOhsCmqnqrkDyQlrJ/UvTRB8obFhKcKTo3ARu5
	 D/Nn+X1OQVfhfynQBaI8FefJFwj2Lgi3MjAyxslQqX417I9rT3pYKJKKLMuQHWiWwQ
	 CO5E0+Efw2fknB7OmIEO0NKqt8Bjam5OE4blXohvCa5ObB4JY2x5FNSJMU9rC+UyJa
	 Kdnp4+diXb6XGnH556ROwuBFiE2CWtf10GVHM+cfndr7jpQ4YHRY7iDEldjmPlfI1E
	 tE/r76zd2LFuumIAENWrDo4+iSM87xTPHwjJuNs6RQzrn/VIhe4u8GVQmXSkWBt2BB
	 qEjuTaUY4IT+g==
Message-ID: <sashiko-outbox-272361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: use dev_dbg() when apb_regs is
 absent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuanhong Guo" <gch981213@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com>
References: <20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com>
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
Date: Wed, 16 Dec 2026 07:18:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: dw-axi-dmac: missing Fixes trailer for commit
  32286e279385
--

commit 308ca505e144572bf4aed42098a0680748762f28
Author: Chuanhong Guo <gch981213@gmail.com>

> dmaengine: dw-axi-dmac: use dev_dbg() when apb_regs is absent
>
> The APB handshake registers (chip->apb_regs) are only present on
> platforms with AXI_DMA_FLAG_HAS_APB_REGS (currently Intel KeemBay).
> However, dw_axi_dma_set_hw_channel() is called unconditionally during
> cyclic/slave transfer preparation and channel termination on all
> platforms.
>
> On platforms without apb_regs (such as Sophgo CV1800B/SG2002 and generic
> snps,axi-dma-1.01a implementations), this spams the kernel log with
> "apb_regs not initialized" errors on every peripheral DMA transfer.
>
> Downgrade the message to dev_dbg() to match dw_axi_dma_set_byte_halfword(=
).
>
> Signed-off-by: Chuanhong Guo <gch981213@gmail.com>

[Severity: Low]
This fixes the regression where dw_axi_dma_set_hw_channel() switched from
dev_dbg() to dev_err().  Should this include:

  Fixes: 32286e279385 ("dmaengine: dw-axi-dmac: Remove free slot check algo=
rithm in dw_axi_dma_set_hw_channel")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dw-axi-dma=
c-apb-regs-dbg-v1-1-9810e9825856@gmail.com?part=3D1
