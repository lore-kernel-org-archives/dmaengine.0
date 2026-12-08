Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689216;
	b=ds8bjN0bzPpA1acmvNLiIzNmULSwsGe/+kpn0S0aXVi7p3/ZBUWvLBFetscKCSpkxRM+
	 iyvBgIZ0xtmo0zOMXVk6bn3eoayOGvbl8xHeixYY7+PZeXCRVBRwt/quXv02y/0f8+oUl
	 8wlDprKEVTvn3Eeux5fUNUEZQbuBlyO8gEYIReoxyMDr6BPrmjtKnKe7DtLl5D2PoO6UN
	 vXW/vG16UNxv/8iPBXf9w89bLhV0kdNMq5vRdEz6h5IKYhrvI9m2P8200PWArtoxHd51s
	 PY6+eodcPyvYl6mn2K5k7svlrvMSO7JfCWdhcRJ4PdWIC9hgsMRjckhe30LpUetqoyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689216;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zoQxGy2wa4/zcRX88wUHop5jZ6XJx2ZtfqJ7CFZw32c=;
	b=qavJ/TleZNy9GJ7pLonZLtlVDKOj8LhHYAd9bN+WcVsFA5hjhnP+TlGwhvA9pPEMcphd
	 pTHGM81GIg9wJGYV9HYp0UrX2o9tNRAL7gPN4uOxDs6dJV4nViFsmusHax4M5gRfwq5tP
	 1/LVoGrqJmPBg1HUGBDCJpzehJJxOF+bWU2q6lYRmydn5obaXdvMdj+GeVYuCv27QHueu
	 cp7Bu3VehnglvVdq4GlaZMRWtL6qOqY49ZKrqFDPsjhXy8Yi1/7r0F7NiOI5By6FSiFpb
	 BB+9z5ml+NvfUGQ+DKsqNE7QDQTjd1sU1zE+JRGqk0FXZdOW/+hjMETBYhpq7iIP4Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNMNimaw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC3E606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 00:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNMNimaw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 388121F00A07
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 00:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689216;
	bh=zoQxGy2wa4/zcRX88wUHop5jZ6XJx2ZtfqJ7CFZw32c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mNMNimaw6EX6qO7IAetbNRRr1XFURN/Th3Cbz2K4GtycMxX+QV5K1LmPC+Us2VgY3
	 jMxzDaSxlsNlKtYCaeiwviwX7miuzMNST1XPf6j6hWxkQzLZiH7ImV6kQZh29d3kNE
	 +zibTzqJqbeHebO5tQQKGKLLybJHudD7nw11jAJeQV150Bj0ObimAuCLU+bj7kBMCg
	 ObP4yFLGfP0JfEXIwuaqBmWGy3Jrf4/LO3vHoS1w88uDoHb8zSofceQzVicoheExT1
	 ntiq5YsvYigXyrsf92qBZzbQfuRlmM+lWihOxsTVHcdH9KUUTB8/im0Ew6MLadpeDt
	 v776iIUD7BYAw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so34057231fa.1
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 16:20:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7r3HVgpU61SMsf/mvJDnJrPJ/HrzNSssaZcp67tHz0jMuZP3+uirbTVORFa2eLICJbsquQY7+W28=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfXf++5soB5Vy3vCwsV/kyBs8tq8IWAEZlJ92LLT9BMKM02+Ni
	2NgrCRYnu65O/xnsQC4CWpynFnxZaqqaY1fHj8dXhxR/hrdHcr+39+hfmwYudoTtjFkBwisPMt9
	eJnNDAbf2MlhKzidrFIsK7lsOF4lseRA=
X-Received: by 2002:a05:651c:a14e:b0:3af:acfe:6ca6 with SMTP id
 38308e7fff4ca-3b0044ab3a6mr27776321fa.23.1796689215000; Mon, 07 Dec 2026
 16:20:15 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
In-Reply-To: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:20:02 +0100
X-Gmail-Original-Message-ID: <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>
X-Gm-Features: Aa3M54pnzpzLMg_94FrKELyZCtFTDlzztlYjQ5G3NK65hCBmzxHGp6l8PbPH-K0
Message-ID: <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>
Subject: Re: [PATCH] dmaengine: ste_dma40: Keep prepared descriptors across termination
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vinod,

On Wed, Nov 4, 2026 at 10:28=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:

> MMCI can prepare the next request while the current DMA transfer is
> running. If the current request fails, its error handler terminates the
> channel before the next descriptor has been submitted.
>
> d40_term_all() frees that descriptor from prepare_queue, although MMCI
> still holds its pointer. Submitting it later accesses freed memory in
> d40_tx_submit(). A reported crash writes to 0x104 through a list pointer
> containing LIST_POISON1, which is consistent with this sequence.
>
> Termination only cancels transfers that have been submitted. Leave
> prepared descriptors on prepare_queue so the client can still submit
> them, and release any remaining prepared descriptors when the channel
> resources are freed. Keep tracking them so abandoned descriptors are
> reclaimed at channel teardown.
>
> Fixes: 82babbb361f2 ("dmaengine/ste_dma40: fix memory leak due to prepare=
d descriptors")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Could you apply this patch?

It's not necessary to put into fixes at this point, it should just
go in before the other patch I have floating,
"[PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA SRAM"

Yours,
Linus Walleij
