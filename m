Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=qfy+gw93hH4s0EPQFqXxH8hx6NVHZcCmc01Pf5bb3KZNanwY7d/+fUMlsZ1cj+QQfn0x
	 L5iqq4/fAr/j2hX9pmBh5kzuV5J+Yf2S7OlBlyIlhF5W3Hp1jj7ZI6yk/N7kYtLQagw3Q
	 GBDJPdVK+ktiJg97iTfQDvdl7m3kEjmreCeO8ORPC74s4lBINrjmfc9j96Dc534DzTAEi
	 4T2YwgfaTlK0Mzh+ZSgk0U1d4/xf54xcDH17wcDo94keqqIHG8rvqPUa+6i3qnzcuOdah
	 MtHU5FnZgCr1Qgh/QSVgHa50qneP+r9MnPK7eb4MLylQ4DSo7TJHod9U9h/22YKIbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k198twuGqzGqCB7UmBOZ9TzcmPP+dvxMtKxQL+Rzzy8=;
	b=ra3cLqYxhgOYJfJRRHvmd6LhU7Qll1wZSZBtRtzcmtJ20Ttd7qqV5ykqvvEZ4YrHrUvV
	 +pi19wF+iIE+UyPoVbdZn1375qr01MFK+/0w+f60p4ARylIjO1T7XhdYprhmjVOZR2TnA
	 NSQZaOnlBycqKs+F3y6pgVG4j6/U2YLRYEpNzdAtEZyBTO777C9VRG39Gq6PiS9qLhgYF
	 XQ/MazOg6fgjs2P3WnUtfKoq4RMRoxj9JGw//k7Ce1DzWqbEZneQkRaiLDYMYloQYf836
	 vzOXlukIBLMkt3wsKHmnEiTrBCqROWWKBn6mk0mlsvEdlvDtq0Nh0IYDNho/ADOkUdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKMSJv+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E19606A325;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKMSJv+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18A521F00897;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004711;
	bh=k198twuGqzGqCB7UmBOZ9TzcmPP+dvxMtKxQL+Rzzy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PKMSJv+lgmKMBSSrhL3A0PnXAmgB2p1GTYOvZXUQ8qkF3sENxzL51DU7CbJuE6xYj
	 eUcCatjzl7PmAhvCvCuftCU+eJY/5Wx0s6iT+xxJkKT/GNTA88syffSVQDT0LxZCFq
	 QUCZZNVgJIdK2VA8pWMeOX3DvtYDfTzN3rHjGtQDTjmbt3dNWU5rv8AoIjwJKhS8Er
	 5lC6/skkzrWmYiRuLZSiIJE34owC6/F/TdQccjKAgCW1NJrlhBzj42Jp4fz55+h3Jw
	 Lsa5bGUE02nXow1Rx5+xxC+GZ0FiA1nM9fqtVjaPqIfbznyTLKg2nfsZ+0bmCGdxHt
	 ORWADtAQZMFRw==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: dmaengine@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH] dmaengine: qcom: adm: Propagate reset errors from probe
Message-ID: <20261130-polite-skinny-okapi-3cbadf@quoll>
References: <179598034305.2.8178651388048278541.pattern-ext-136.24@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598034305.2.8178651388048278541.pattern-ext-136.24@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> With fw_devlink=off on IPQ8064, GCC can unbind while ADM is probing.
> If GCC unregisters its reset controller after ADM asserts reset, the
> reset core invalidates the held handles. Deassertion then returns
> -ENODEV. ADM ignores the error and can program its registers and
> register a DMA provider while the block is still in reset. A NAND
> client can then time out waiting for DMA completion.
> 
> Check each reset assertion and deassertion and return the first error
> through the existing clock cleanup path, before programming ADM
> registers, requesting the IRQ or registering the DMA provider.
> Keep the reset order and the 2 us delay.
> 
> Verification included a source trace of the reset and clock unwind
> paths, a 32-bit ARM qcom_adm.o build with QCOM_ADM, IPQ_GCC_806X and
> RESET_CONTROLLER enabled, git diff --check and checkpatch.
> Runtime and hardware reproduction were not performed.
> 
> Fixes: 78ebbff6d1a0 ("reset: handle removing supplier before consumers")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/dma/qcom/qcom_adm.c | 32 ++++++++++++++++++++++++--------
>  1 file changed, 24 insertions(+), 8 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




