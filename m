Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935632;
	b=pie+o7yTE7v2+VPUhERB10WiVrX80N6QL10HHG5i4YkgQm4L+X9HG68pbCEDo2YRxSAW
	 8aYsPgDO8ZGiPvpKVVnujTdsR/nxLLulwBTvyQpSubrsfb1rzxUxIqUT/4PvXtHOcB/ff
	 klhbcNWOwcr4b/TO7xXZ14g9qeD8ewSP/i1OJ/E4XxMdmoWe7ojI1sM2rSZ0/xvgGlNAH
	 OnyxUsUD1/uhcWBMFOy7f0pMUWkdAHx+gdy7kTwnHrkZg616HY6jkBcyXOI5YA1TlsKV6
	 OJAlhvsPfvlRFjg0GcHwELagk95shL3ZFy9FLfUisSOGROAI9K8JNVOodeyrCN5fHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935632;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gTeBHel2kcskBVMo8heQtc9nFxDJVdKuN7IRiBO8EI4=;
	b=r115zoggNZCl+Zclj/POGVJuhZsgoWJw4r8u5xJwYaclvtsPEE7DZrytGUvDDJry6SA7
	 egfrodvapxTAr70A+V5OHtyZ6HWp01aT9PGmx4gRYE2+D3xi4NKjXg5oh3qx19sc7NxWu
	 q/gbbHi6iWFhx4kcIMMdvsdGW2UW0HYxSZxWXF1GkISQs/MnFsf+RYI49UYXXZ7oWyrsQ
	 oiKrMxnHYmSn1F3BtkiOwumXrLeyrEN4y93gQy1LmnNjx7wD6hCxq3rl+HICjb59nuT4s
	 LST1C+JHmOKTeu/hh36bmcoTW/sgrnvh02SSjF/mnaZALRA8G4FPGaYzz5Jy/q/puLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hmf6PQAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63E4606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 20:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hmf6PQAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C881F00A06
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 20:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935632;
	bh=gTeBHel2kcskBVMo8heQtc9nFxDJVdKuN7IRiBO8EI4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hmf6PQAmV7UYMVaLvcDx/uJtzRIE0rn2tCHgXQBAY6DT+1d0oHL1B0wCzBCQJntfZ
	 b7BVX22fla9xqdNN8GP+RuxRxuxgDo7md4G0D0us2eVxsgVZ4ncK8/bWD1dclKeCWI
	 4tcCWMc548ZakbiGng+12bVcR64BoYXYZ64C+/WA7USAzJaXwaKvxpcoJrf/sU01/c
	 0wA6+I6aMgdyyjdo+wwl29YcBKepDfIqhMiqzyw2IOdWFqGWLu4vqAtiHFVDve81Zu
	 /+Au1CbBsAWVHDNgpXXuPhcrKRZRiBgQ0JxXfkGDgd/BCSO61O9FOlpUlKqrEp1TMK
	 6wilLJR5ch69g==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so104525e87.2
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 12:47:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHydE90tk3Q1stNZarhArRYpLhC/ROAgTCaDDQMLrRqvxBAjvxnFJskc+BUbeca+GaZb22P4wijJN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uElFVwlSOWQ3dghMwpTrMTwLy4QjBh8dJ9f5QcDZlS3q8V95Z07
	EwqkjtjttlrH6mfUMqYajW53rHWCjxQ7FQ3C4pxbHEpa879tPfOt2j+TuSMeHuNqGbwBcoZ2IYJ
	huqYWdmLy1YglP7qd4qnfdx9f2JyBhIM=
X-Received: by 2002:a05:6512:159f:b0:5c1:5c55:2d38 with SMTP id
 2adb3069b0e04-5c50552364dmr78438e87.25.1796935631456; Thu, 10 Dec 2026
 12:47:11 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200719.3541000-1-lee@kernel.org> <20261210200719.3541000-2-lee@kernel.org>
In-Reply-To: <20261210200719.3541000-2-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:46:56 +0100
X-Gmail-Original-Message-ID: <CAD++jLmRcQzYxg8CSsVsGH0MrkSBqgWJo5ZdoE+kZ_ixQs99qw@mail.gmail.com>
X-Gm-Features: Aa3M54od4jtzwW4xUYmXU9v1EUfK477aesBDhhBvczFCXtVCjfcp8zieXCQBtoQ
Message-ID: <CAD++jLmRcQzYxg8CSsVsGH0MrkSBqgWJo5ZdoE+kZ_ixQs99qw@mail.gmail.com>
Subject: Re: [RESEND v2 01/11] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Peter Pearse <peter.pearse@arm.com>, Joachim Eastwood <manabian@gmail.com>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:07=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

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
> Signed-off-by: Lee Jones <lee@kernel.org>

Looks right!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
