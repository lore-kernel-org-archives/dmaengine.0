Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452652;
	b=cj5EwIsGSz7j+Tx+tjscHTxXLyguvsnHPzTl/Nxxhk9NyUMjioei3VYGVjP2PZs7dbFq
	 zLLfJajS00sA9f6dJeRZEHzdBU4q3RSpOBoQ1D6A/B178xoRPkKQxCXxuJD2PLOqS799B
	 oYM4g1XfqLpwi0nn4AtB+faQ+5R4fJK4K6cAU5zPnhUjAfxI+ZdvLQP6y867K9foSyIlI
	 1Fxc4/e8xqF9q6n+i8VNVgIG0ragSjeM4tKa7HqSyk+dzSERKgbe++CNlUdJIxVy3jsQf
	 HsPeHlt/AFNYM6uwx3P7l/WLPHPwkKbvhZPkw/FQU29vnYMdiF1Ztb4hlotnPt8m+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452652;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k0gKizUmgYvw+JXdzyRBVi8vYRPzEgY4nnJZtAWa6tI=;
	b=IhDEPZTaozxWOP5OZ1ipLnEnY5McjUAmJIrhBkgqIyCDRFaPChQg/9aXnYCbrsQe/cDB
	 VoICt/gNV0BeQtbs3wP8ypzJEDTcXYqMzs+zvaft+thS+1fhG4aoZld9nCLxYsSrT3svw
	 pztxWTzU+3cLQa7Ts5UpycPnNC02p+b0TeHUQ0aPQq7HTgqx3CbfClkayOLbJpUQOJc7J
	 ByGmE+M/50jYpJAIoApakYkQ/pVYxURQbJQ0EKTJqtTFblQLGn50a16qj9UNSJjKHNG2+
	 ouEYQqzU9cptq/+XWRqwiRFqVfJrTHgBRAEILZtQzh4IAdfyDSedrnw/8jhpAO7u5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcfN6Hby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26430606A33B
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 20:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcfN6Hby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01A21F01566
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 20:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452651;
	bh=k0gKizUmgYvw+JXdzyRBVi8vYRPzEgY4nnJZtAWa6tI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PcfN6HbyI/gZe7WvKYXoR7YCxFs6E3taFm2m/WONVECH25GLIGA8veB9JMghcgeH8
	 KgsLZj1wDoWVBNkkig5LKMxv/Q6RlqEMTHf9j1lmWO+FcGuw28Q7Kd0lO0kyQCXlJ0
	 M40AFgzYC3YvRujAfhVa+HDZhoVnuQjmv+C/pnvt/LTelmHnJMbWGr3rfEESBtsNK5
	 aF+/y2uaGTUMaFuZTwKwwkGL3f/Wi2ttgN1eTCh69tUC8qOz0mCPe+1P2+muRGhRwT
	 tW92yxdYxv4SRalXlxTX37f0d+8z3FO8Hbug7H8hMz7kpavFtdSyY7eAoxS+FJHHrO
	 HjsUDuakQcnzA==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b00573377eso532821fa.1
        for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 12:24:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEUy01K8lrGQIHuXoldd7JCajp9eQ8+0ZEeSXytbHaPY7lLratq60T3VU+oxEjeC0aMg8Dnfq9bUaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs8JUmi7yATmBqS4ZoWCXRPQtNQ+4JY+WTdeXTAVjPZ5l8v/pV
	YlgYKyqQNzB5QBlDerEDbMP86i7TG1XZOSae0dkADUZCGrEUa1DJSNgi/pimw0ipVhwUeNfbN+G
	pw8x3ucJWZ68L//msYNtNqizc0DjLS1E=
X-Received: by 2002:a05:651c:a170:b0:3b0:3fac:36ee with SMTP id
 38308e7fff4ca-3b9ca5b5e94mr12001791fa.13.1797452650576; Wed, 16 Dec 2026
 12:24:10 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216191002.2963792-1-lee@kernel.org> <20261216191002.2963792-2-lee@kernel.org>
In-Reply-To: <20261216191002.2963792-2-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 21:23:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLnuGsssAzFM7_EPvwOWwpj7RNeFrxOz43w7t2dnQgu=YA@mail.gmail.com>
X-Gm-Features: Aa3M54oxSUCbInFAHJDusOGzVo0oBUFo3EhY7dm1wRSOK1HhZffj5hw_Rfzt4ns
Message-ID: <CAD++jLnuGsssAzFM7_EPvwOWwpj7RNeFrxOz43w7t2dnQgu=YA@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Peter Pearse <peter.pearse@arm.com>, Joachim Eastwood <manabian@gmail.com>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:10=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> pl08x_of_probe() registers the controller with
> of_dma_controller_register() before pl08x_dma_init_virtual_channels()
> initialises the slave channels list and before
> dma_async_device_register() registers the slave DMA device, and
> pl08x_probe() does not unregister the OF DMA controller if subsequent
> initialisation fails.
>
> Move of_dma_controller_register() after dma_async_device_register() for
> the slave device and unwind slave device registration if OF controller
> registration fails.
>
> Fixes: aa4734da6674 ("dmaengine: pl08x: support dt channel assignment")
> Closes: https://sashiko.dev/#/bug/linux-4e233fb9-3b0c-4442-b601-c6706c9f5=
aba
> Cc: stable@vger.kernel.org
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
