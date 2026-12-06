Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598564;
	b=RfcUktlkxpOB88vvHWy3lNvIaWDaZCz3L35w34ku+ZClmpbOdXHrR84aqC/h4sjn17QX
	 kEZc7wCZu+ncr6rm9N5ivJNyEL+BpT9pGCoQnorEOl++wEPmJ9QnzD0LdKWRWbA1kNgP+
	 UDoEQunvkee3CSONKR4Ka2FG5YqHGPtTeKSQZTNFwLtaPYyu6FCkDTNsu3Ia6qu8/UPrd
	 uJcCxYMBaM94K0PzllxK5Te1ZoUF+nd+hajUKBsP6ffEAoyiFmmL8mefdICLpFcslU4rW
	 K31GCyNxvTT38rElu9eBJX2iACkaojUUFd+5LDEel6GN8gsVkS9LWo8CGzkootqnGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598564;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sBT1BhqujXD+ifAemjkf/y3otVsJCcgJXxFnswp1zCM=;
	b=23n2xFXK3tSFLoFkbhSRTmpl5n2Nz+vvnlMCDJjgMW52IZApLArHyMwJpqu9Q3nL2s0A
	 t2z+nP23UUVtsX+2Py9kcsSVol1DHtO0wdEedAYONn4WU1X1KtbpM9r2c8u2HEdhLTKdR
	 l4Kfguhh+7pWFNHjRtXqVNbrviWskJTxH2bnMh/3LkGnNHNR3qwnZQUnnCwxVnaCl4Oer
	 KnPJu2pRpDJtCDAOSXZxVZ6H0KGZGIAjrq+3Ig5uJO7p2YLWyGny0SS6Ptgcl7UZFms5x
	 hh+7Fmh8dvqf3X7eQgLcf816saayPLO6l1DCMrWkmSndhfZQRrqhEzAoouJOVWIZMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j8r9F3+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098DC606A31F;
	Sun,  6 Dec 2026 23:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j8r9F3+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5DD1F0092B;
	Sun,  6 Dec 2026 23:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796598563;
	bh=sBT1BhqujXD+ifAemjkf/y3otVsJCcgJXxFnswp1zCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j8r9F3+RuTAvQj+5zo9v6Jx9cBWnDdybzVN3HU3A9t9WCo6ka/Pu8m7xTEBtL+J0B
	 JzNUoiswznCb3WhWn0UlKjGVOt8GfK5WWhTg1+FdtyjJbZNnlylf6sAHfqKEOoC+gv
	 ZwuG4v2Wrs0cqaNdxBaLp/F1s96xBTeWcqJve1eY=
Date: Mon, 7 Dec 2026 08:09:18 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: ioatdma: Wait for kobject release in
 ioat_ktype
Message-ID: <2026120729-grooving-gesture-e2b1@gregkh>
References: <20261206172157.3910122-1-irogers@google.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206172157.3910122-1-irogers@google.com>

On Sun, Dec 06, 2026 at 09:21:57AM -0800, Ian Rogers wrote:
> struct ioatdma_chan embeds a struct kobject whose ioat_ktype lacked a
> .release callback. During teardown ioat_kobject_del() calls
> kobject_put(&ioat_chan->kobj) and release_ioatdma() frees ioat_chan via
> kfree() without waiting for final kobject cleanup, causing a
> use-after-free if a sysfs reference is held or under
> CONFIG_DEBUG_KOBJECT_RELEASE=y.
> 
> Add a completion-based release callback to ioat_ktype (the sole ktype
> passed to ioat_kobject_add()) and wait for it after kobject_put() in
> both ioat_kobject_add()'s error path and a second pass in
> ioat_kobject_del().

Are you sure that using a completion is ok?  What happens when you are
removing a module this way?  Generally sleeping when tearing down a
kobject is not a good idea...

Did you test any of these types of patches, or just throw a LLM at them?

> Fixes: 5669e31c5a48 ("ioat: add 'ioat' sysfs attributes")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> Context:
>   Following the Linux Plumbers Conference discussion [1], the __must_init
>   attribute (wrapping Clang's require_explicit_initialization) was queued
>   in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
>   Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
>   Require explicit initialization of struct kobj_type::release") annotated
>   struct kobj_type::release and marked remaining sites with broken kobject
>   lifetime using FIXME comments. This patch resolves one of those FIXME
>   sites.

Ah, you didn't test them :(

Please test all of these for race conditions...

thanks,

greg k-h
