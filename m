Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338302;
	b=aLujhIrIoHwuKYpPYbuD/loNFitVduO9FHL8ijwExRV/iMg8zkIQZXLhUi9YrPnHJCD0
	 fbfnIEjVu8+WBVkHe3lx+LRPrxZ31M1EF//Xia78sA1J0ASbcjD05KtoOTy1XXmomrfJZ
	 X6ABxkR3DtU9fd8RsRQPg3+hFYxNJsTCOInb8zZPBO1jl4IzZeyGH72f8IZ28Odf5UcOW
	 KXc7blnSHkL1/jv4/HOsn/GORv7uFJQYReMkncm5iNG8EQvClhDdCMkGLpDIKB3lQe7bs
	 wiAPdKhzn9DcNsxhWDjSDN6XsSVlH+fHTmewWfn/vubQNBGPIfPyJ6c7lpLT7BuCx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338302;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1UVoaFrXW9Tm3dYZvpnuJqeDlSUApcXasqTXbtqsh80=;
	b=mBDZlo3Y3fzUe0Mfp2OjTISPkHuDZt8fEO39QEwBlPDajqbZhTKEyzMInE5cZozE1FBZ
	 5uIlfx4FAiFDM91zBYP1rgFBrZVzQV7eGXfei0CSI4A3DBPC5nwurZ5p+vvNEUg8ySDZx
	 +pLqp9tDMP3BDMKB3i1qWhv3RaOu1ljZVNWklh61uRUy9AJhd+uPk97dq82Wc2bD8HpCh
	 0i995Hp6A8fW8AzqWNuvPzROvDDUFcH7nTls2aGh120kUYyaPzoXy1w1XAKBYD5k2Ove/
	 EmEUxsx2SqYQjEs8VNmXCrLsZjC9RFQR7gorfsJNGwGnK3U2S2RHSM80VW/RttGJERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSFe3nHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1340F606A33D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSFe3nHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2F91F00936;
	Tue, 15 Dec 2026 12:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338301;
	bh=1UVoaFrXW9Tm3dYZvpnuJqeDlSUApcXasqTXbtqsh80=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SSFe3nHnG5xtCqSRASBXpW1YFq6O7ZXQdLTg/ev2417NpPbpFcTeWNYv+P1+xNCHz
	 SmzO/FQ83DQEJnh+PcHPkHeGFaFctYKow6vNeg8kTtyKijcvrvkb9FqY+uS3CX1SEr
	 zzjEMkJ4K2H+QxuV9z7dwtmz7TPDJAVut4r99/wQwriJwL8mc3WS64GEQAJwadK321
	 qox0xNXdcRZhhAWCe1LREd+C4Pdm7EkbVthh0Bt+ED1hTt2RblSnpbGfWGMXR+T4ZU
	 nP6yA+cR9xdfuWgLICUaxW2e0BQq6YPYXIKLF7E2hyHYPzCNsNiTpaWYYM1kQBjox0
	 aEZNZH32Ng8rw==
From: Vinod Koul <vkoul@kernel.org>
To: Julian Braha <julianbraha@gmail.com>
Cc: Frank.Li@kernel.org, dave.jiang@intel.com, peng.fan@nxp.com, 
 rosenp@gmail.com, dmaengine@vger.kernel.org
In-Reply-To: <20261203173623.2525466-1-julianbraha@gmail.com>
References: <20261203173623.2525466-1-julianbraha@gmail.com>
Subject: Re: [PATCH v4] dmaengine: ppc4xx: remove dead 440SP code
Message-Id: <179733829952.276377.2025499772576088125.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:19 +0530
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Thu, 03 Dec 2026 17:36:23 +0000, Julian Braha wrote:
> The 440SP config option can never be enabled, making all references to it
> dead code.
> 
> The only board using CONFIG_440SP was IBM LUAN, which was commented out by
> commit f65573314e4e ("[POWERPC] Re-organize Kconfig code for 4xx in
> arch/powerpc") then removed by commit ff5f483f3091 ("powerpc: 4xx: remove
> commented out Kconfig entries").
> 
> [...]

Applied, thanks!

[1/1] dmaengine: ppc4xx: remove dead 440SP code
      commit: b0179771c2a2d94462856cf3b94f0528b310cdda

Best regards,
-- 
~Vinod


