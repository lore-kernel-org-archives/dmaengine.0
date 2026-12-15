Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332318;
	b=FYWTvY211cVL+zImNvnsCQbhmvncpYNjVdWgYMvcf6semgT0/a2faRxdexg7PhhyQJ6e
	 b6nJ/RLO/EjlUjmCzqYMKzezLb+FE9jq9ueeAiftfokwO0ZDWA4YjKjvp42XGYzHDYkRH
	 U09+jDArCSevsi/7RaZjassFKJTSm2iqbnOO80djInxoaxu5FNrGcqoZdH8HJ+MrE3GU3
	 mcTplLrwz+yh7armnl0ytgU5fhIhKdivrQtNL8z8bC870mskcT9Uae/kJT884lbA2b6GN
	 zxvGYIGk76qb9hIwbG/YhSZuFli61ASSmM6tPuc1akWl46hqzTLWucCf+63P25SR12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VFKAxR+rUlbq34AcV9MdmyfXhgH8ONSdyryu5aNMJYE=;
	b=xSZA2r/cklPCy8T6rEfaeSERf5aFwNDTHvVuNqBObWnFbv8M26nokYZRs4mcUScqko91
	 6VmXzog2RUri3fSuXz1NaP5nHcEkOMAFRCGHR4KwfH4LzMu888ya6IjFrzFV7bUnSp4jO
	 h7OTRQqiHTgHzUlup+0R2NK44caXplx3xOlqOtgzHs0O+PgkC65Yd8oEj8x2zKRIxhCU9
	 QdcKhAfd0Xmgzr/Fr1PmguDiX4G78J4KHhPC6PUnpgunckLKaLrkpROlrDQG6/Njn34KG
	 tW1IDU4kJJAqLe0PARIZCMiAl+9W90/6knC6EfnZnxCaaxtRXl1FeDBiyaIMkDuZM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXrqZ0LH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EC4606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 10:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXrqZ0LH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A65B1F00936;
	Tue, 15 Dec 2026 10:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332317;
	bh=VFKAxR+rUlbq34AcV9MdmyfXhgH8ONSdyryu5aNMJYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VXrqZ0LH2OTz6YE71BVUiu/sbYOG1VaUAu+k0PrbmqG2ltyc0yWZDVkptxv51GIgj
	 x+/ij2uOPxncfhkKxg3pJ7OGR3jWNJF/TVCmLR+I436vBrVSPbtCMRXMx2rDYL5HPc
	 76zF7jusoDexIRu56Tmncd3IIZ+2U4CqMygP+VwBiaDeFAYJrvWsWHZDQWpuiVpGRq
	 aBx25hK8ckZ9n80/U1LAfGqNf/Y2KH/2o92Gqqgy8UDDKgtXHK+UqsjGBST/W12Js4
	 FeavSInosR1clSaxdmL4Ra3rCHXUp0M2wvgeR23XxqvKhpcqcgP+w/GD06cKfUd7Kl
	 UAhxLJEqolVqQ==
Date: Tue, 15 Dec 2026 16:28:33 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] dmaengine: ste_dma40: Keep prepared descriptors across
 termination
Message-ID: <ayEdWROaGiR1rSVY@parshuram>
References: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
 <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>

On 08-12-26, 01:20, Linus Walleij wrote:
> Hi Vinod,
> 
> On Wed, Nov 4, 2026 at 10:28 PM Linus Walleij <linusw@kernel.org> wrote:
> 
> > MMCI can prepare the next request while the current DMA transfer is
> > running. If the current request fails, its error handler terminates the
> > channel before the next descriptor has been submitted.
> >
> > d40_term_all() frees that descriptor from prepare_queue, although MMCI
> > still holds its pointer. Submitting it later accesses freed memory in
> > d40_tx_submit(). A reported crash writes to 0x104 through a list pointer
> > containing LIST_POISON1, which is consistent with this sequence.
> >
> > Termination only cancels transfers that have been submitted. Leave
> > prepared descriptors on prepare_queue so the client can still submit
> > them, and release any remaining prepared descriptors when the channel
> > resources are freed. Keep tracking them so abandoned descriptors are
> > reclaimed at channel teardown.
> >
> > Fixes: 82babbb361f2 ("dmaengine/ste_dma40: fix memory leak due to prepared descriptors")
> > Signed-off-by: Linus Walleij <linusw@kernel.org>
> 
> Could you apply this patch?

Done

> 
> It's not necessary to put into fixes at this point, it should just
> go in before the other patch I have floating,
> "[PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA SRAM"

Okay, thanks

-- 
~Vinod
