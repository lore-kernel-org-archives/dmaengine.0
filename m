Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599535;
	b=TU9kXQeDXmA5JlhjgdlilB73boPcSbM0V68xZ4clQItgo51SBNtzISwJtwg512P8FSBn
	 genFvtUUNQPNfoOtZ6nKFJBhKSMPamywrNxTkcbCsyZS4k7ira3kSP5011KdJDG5NKfvR
	 uY89C99rk408ZU4SwOy0P1gdNS7LTVp1NgcGuTScViMYWPnIJ62URaY+iGPQ7qfaM5whD
	 c+ScgyZABw3FyhCRk3UhuH7U/Z0QtAAa/8RglAFw5nKGRXqDa54SGptO1e7KWRmbK8wDV
	 8WmChkH6+DWT6tKhNtCmvypQISm1SvcHUU9BeLieO2SUwaSl18DiElllJpakMAUkTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vkJPjJP/YOk5u+UlmqBFSHDOYq7J1SEXCTT1+2VLgYA=;
	b=r3wN/5mb2ToT4oqjbdhme2Dr7jfkrLhgAjTCMbbk157uLT8hEuGuGPq9DKRZDY9wryyp
	 hRLrum4aFBUs+PYpJD+Ay192MHk7uJrC+QscpxvWt2eCHDIuWSU6pPOkALAHikO2AEkc7
	 h4a0ggq8koS4O/UImr7rVrVIk0bsmFcbTBOx8FxcQYkVYntycBziRurBLOh5FhniuHMiS
	 vfetB0Au07Ada+AbXWXkBRdh47xaHswmQVnT3i+D0UZNHwOXgFNNzERU155WGNaeuUISY
	 jl2zB4F3QBvgpRA6NkWpl5iu6dxbsBdXehkM6DHBqm17rsFqEDeFNST/pdaUpNyRX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Shx0ORe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1368B606A69A
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Shx0ORe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834651F000E7;
	Fri, 18 Dec 2026 13:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599534;
	bh=vkJPjJP/YOk5u+UlmqBFSHDOYq7J1SEXCTT1+2VLgYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Shx0ORe97Tblil2nb1Hfz3H4xyNip3guJTQAb3wQczRPRcXWWN6HfltDWebsDAodD
	 qqMvOM9aLphX87dA+5J7q8aGto1ROAhtqfPlUyha74kHaDudXojxbabbp5MKEe4Wbc
	 dJlYL0LdOESO9IaH8+T+4SGgyRaC781aRJ02UEMB8k49/xiMrysgE23dnzicyRLrd8
	 FrgQJOoBaYb9PfbF8bcatV6bxb9LytHwOQf1xlfg7z5wpDbUoCBn4ihL1u7NJBNQaz
	 k7h3cnlpZPLLoEBqwU8Uvys5rp6ltL/xB1aj1ledbHvtlKKhnymvv/s9AXLpzglJUy
	 2niICdSQyXPKQ==
Message-ID: <sashiko-outbox-277727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dmaengine: dw-axi-dmac: drop messages about missing
 APB registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuanhong Guo" <gch981213@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-dw-axi-dmac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com>
References: <20261218-dw-axi-dmac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com>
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
Date: Fri, 18 Dec 2026 13:12:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: dw-axi-dmac: missing Fixes trailer for commit
  32286e279385
--

commit 4b28aa32806fb20b24efee463b026246b4c3fbce
Author: Chuanhong Guo <gch981213@gmail.com>

> dmaengine: dw-axi-dmac: drop messages about missing APB registers
>
> Only platforms with AXI_DMA_FLAG_HAS_APB_REGS have APB handshake
> registers. On platforms without them, such as Sophgo CV1800B and
> SG2002, dw_axi_dma_set_hw_channel() logs "apb_regs not initialized"
> on every peripheral DMA transfer. With debug logging enabled,
> dw_axi_dma_set_byte_halfword() also prints the same message.
>
> Return silently in both helpers. The absence of these registers is
> expected, and probe already fails if the driver cannot map them on
> platforms that require them.
>
> Signed-off-by: Chuanhong Guo <gch981213@gmail.com>

[Severity: Low]
This fixes the error-level log spam introduced when
dw_axi_dma_set_hw_channel() switched from dev_dbg() to dev_err().
Should this include a Fixes tag?

  Fixes: 32286e279385 ("dmaengine: dw-axi-dmac: Remove free slot check algo=
rithm in dw_axi_dma_set_hw_channel")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dw-axi-dma=
c-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com?part=3D1
