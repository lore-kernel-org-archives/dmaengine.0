Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338289;
	b=malmW0z1+qvUD224bvN9IDZKh5udf9jJm1yI/7IV4P66lu+HIxBbNERw3yXmGxxnvWFz
	 DvypBmdgUvm8Qd42DBmMPyZPc3o32KS/nM4iCHIl+BfpSM91OK1f4mlfzLkChX48+3Im+
	 j3CHe5Wk2APJNnhQmQzGfgU5bpB1Ka738UiTL3LXoKpGZQYYRD6O8+I2mtNpbj/KnnWs0
	 3GnFM8fdarjyh70PBkN9GmCpYIiscQT4GANP2YC1xG3/TvB67xxP9OWvuUl/1bqSpjiYE
	 1a9QuSfc+hNo7hyc7h2OQsZsop+DCmkyJ7l0eXbzZJ9h1U2nQbVF5cWI5qWzXQE1ymQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338289;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=nJzOeTJEGzfdFNCHbni9rhh+WcYU1Ji5q9nM5yF749w=;
	b=QAcTe4uQ0n0X+wrIH/2Rr9nqYd8ZUVFKhlbh4Xm1OPwoegmPXaRZS6MFqxpp3/LxOknP
	 nC+QiJBxHA4oSw+w9JHF5dDKUB5pMfjGJ6RGUw1B5S1+RU22709zoMuQH26uNu+Vic5v9
	 tdaGqw6rMR51ckr7gYaT66m680crKOiB8X93ylyS9w0tBLzvjCz4BhrWMKGjp9DzK5Mxn
	 2M+oTbICLoo7zZPDUG8t5qMOM885xjFGzb8+tr9dmL26n4fTkmM9/KJIu+TiC9Ky1tuHo
	 sr2wH+JeeXFtxZ2502wwWwml/HN1eVismUsfHMwLYL9T6pEP5J6Nc/ybCdejeNwu7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnRaQr1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAA2606A32F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnRaQr1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4686C1F00936;
	Tue, 15 Dec 2026 12:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338289;
	bh=nJzOeTJEGzfdFNCHbni9rhh+WcYU1Ji5q9nM5yF749w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nnRaQr1Ei3L7CF2Ccg4wBWFJv9jeCaW9ILAfroYaTFIr6nroj9GOn8yR9+h4BitMU
	 Wkc9tQ6uh2IkkCAiXT2Vr1zrPQfWkpCgffoC6XST/3vH+NX6Dzb1vmCn1gafFEh2eG
	 dd9Bg26XwE6CoGdtTH9otp1YvxgwveenjN0ekOPV5ECOkyLe0gg/iJmA/34potSbhF
	 UWW/nYKu6JmgcsjXe5UTy7r9UsihgRA6Zx7U4bPShsVYNr3VY9+aFs9f2wpsoumPwP
	 cufqI2Yq/uJZOEOdCAFXVt8EVQ/WEMv+0tuhRE8VKJ/D5m2r32b5kvBrZD+pmxmg8X
	 5n1w6dYix7rXQ==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 Ulf Hansson <ulfh@kernel.org>
In-Reply-To: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
References: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
Subject: Re: [PATCH] dmaengine: ste_dma40: Keep prepared descriptors across
 termination
Message-Id: <179733828684.276377.148163528596326491.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:06 +0530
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


On Wed, 04 Nov 2026 22:28:02 +0100, Linus Walleij wrote:
> MMCI can prepare the next request while the current DMA transfer is
> running. If the current request fails, its error handler terminates the
> channel before the next descriptor has been submitted.
> 
> d40_term_all() frees that descriptor from prepare_queue, although MMCI
> still holds its pointer. Submitting it later accesses freed memory in
> d40_tx_submit(). A reported crash writes to 0x104 through a list pointer
> containing LIST_POISON1, which is consistent with this sequence.
> 
> [...]

Applied, thanks!

[1/1] dmaengine: ste_dma40: Keep prepared descriptors across termination
      commit: ae3981a9dbe58e85221b3ff64e42aaac01ad426e

Best regards,
-- 
~Vinod


