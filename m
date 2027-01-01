Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790996;
	b=XVPP2DIQWF0IIZ+D8GOgWSE5Pha7zI0G9ml92Ga+o1erj4xBvUlaW//PSC6kB0PBSqNp
	 +eXjuh6vgiA1NGzxkCH2bxJvsBgEW+NVGISf/wvWUFcLiqHkY1leHVCO9pm747OB1bnTE
	 FGn7AFbvn+hPvaUDvqHhuVzlHD/a7RZkoYvLSYXZ8zmYJCfW8qLfJmsB9fEN4yELV+40P
	 hKgZ9tGix8s9oqCia4Cmjm6dT4FcaCY/WNcZft/kyWcDmNiZml0qUgiNWcmkdjraWlP2H
	 yKd1Mk7bWEBMr3Rt436qs2Z3IWxHcYNLr7ZJ9nc2zCmIuPSdWg3453o5SGPRrIzjzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZlyQd8Q1D1z2Ru9wSlihbF8hbsX1WW+W/PTwHcVvhvE=;
	b=IfxsJw33zCZInbK55STf94Zfe2xNEXWi3nRQsneqZkfRTW8FAsdFpSCCInPmjvHFLrAY
	 BO3oqnS1WaPbzzKdA99iIVO1gM+XhdHThV+3VdJFVx2xTWaJEyeoKqP99nT0p0+z0tjky
	 nVFq63N7RD5bSzUAkmu5V0xhZ3cnF0aDJQtiScB5uKJecNtfWPrjt1gtUcExG843Yyfa3
	 S18hY0HDEP5kR5//UwDxZpRvNNQ4wTjfQz24n1FXznosDIf2p/ZM9+LcN6C2Gcsu69WzL
	 D85EFOV/+izLlzWrvfJMjU8HzPnQKCTIKZY080XzBksCuanWSWTStfrEFH2H8uYcItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hu3t2G4r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6209606A31F
	for <dmaengine@vger.kernel.org>; Fri,  1 Jan 2027 08:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hu3t2G4r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458881F000C4;
	Fri,  1 Jan 2027 08:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798790996;
	bh=ZlyQd8Q1D1z2Ru9wSlihbF8hbsX1WW+W/PTwHcVvhvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hu3t2G4r3ujI7yFJFEz8f271m+yfDij7o3jQn16wVTee6H0j85Bc2dF4auky9DjJo
	 7im7eWOt3VqX3TWRMsXMu+LV7uPbrOLGbDa84A0L9dDUR51CRfkjaYbyxCqoVHd0pb
	 KZMng12ckbjbBpw2uAvEw7LoT00xoW8+jSnkRy2JQJLfTfv7UIYSq5+9prPWPrg4Bp
	 phSdCZ7x5fDbw0xByfU1AZEzT4nWtD+PIM2R+FnTD/cZv43wZpcuOjQ/FYRu0IAJ15
	 Q+Q/Q9Kgx78uVFJ3ALqgQm3VqCu8NQNvid5koCeY74JR0Xgs2OKBUGBjM4oTAjx0HA
	 WJSlGTeX6BO+Q==
Message-ID: <sashiko-outbox-294557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: ti: k3-udma: Propagate RX flow configuration
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20270101074556.254-1-liu1298662399@gmail.com>
References: <20270101074556.254-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:09:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: ti: k3-udma: commit message inaccurately cites J7200
  MCU CPSW
--

commit 5496b038fc7ccff41dfcd4ccc7b333922fe89a25
Author: Jiawen Liu <liu1298662399@gmail.com>

dmaengine: ti: k3-udma: Propagate RX flow configuration errors

This commit returns the error from tisci_ops->rx_flow_cfg() in
udma_tisci_rx_channel_config() instead of returning 0 after logging the
failure.

> udma_tisci_rx_channel_config() logs a failed TI-SCI rx_flow_cfg() call
> but returns success. The caller then skips cleanup and can use the RX
> channel despite the failed setup request. The J7200 MCU CPSW uses these
> MCU UDMA RX flows.

[Severity: Low]
Does J7200 MCU CPSW actually use udma_tisci_rx_channel_config()?

udma_tisci_rx_channel_config() is only called from
udma_alloc_chan_resources() for dmaengine consumers.  The J7200 mcu_cpsw
node is driven by am65-cpsw-nuss.c, which configures its RX flows through
k3-udma-glue (am65_cpsw_nuss_init_rx_chns() -> k3_udma_glue_rx_flow_init()).

k3_udma_glue_cfg_rx_flow() calls tisci_udmap_ops->rx_flow_cfg() directly
and already propagates errors, so J7200 MCU CPSW is unaffected by this
change.  Dropping or updating that sentence would avoid misleading
reviewers and stable triage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074556.254-=
1-liu1298662399@gmail.com?part=3D1
