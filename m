Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344404;
	b=3f0TRi1ckgB4IB26lcSBEsoRBIYJRck+XKQcy01bb29jdKaBJ3gHf6Mm7wz9i/dx23vW
	 +lEB+VjebCmZ/l3tZh3LaIL1OF5E/+pyjTxVIqoClhs4iiVPXgxKneirCVCO1eX2q3DV9
	 Daabz0A3FKXVt+3FuNOYMwE2e4vXirXL+VSTVWq+Tnw7mtBmLHMiRlkXaTQznIIdXOjXz
	 dOsmefRPGmyfPxEleUsAsP3zTI7vzyyDAQEKjJ5+d7Wpxf/Mbw6SeNCJ+31zfu1Z1IdHQ
	 vR/mh5hUUx0axrcn7kIwdOn1dQnksRIJk+9PzxJc5UkGMCwC0pM31I7lTFHKV4V8kNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344404;
	h=Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CN4pl3Vr9/FdGv7ePlXdsFFEyPgUYfyOTPniNQOBvpA=;
	b=VZ8PTiA4v8X7nX/j4QMDT8vtG59Mzcaz4SPMtQ0STCgOXICxdHpsP2BVmMl1lSy4RvbG
	 9ZtipSoQg44GvsutYQsjieBI53ep2178uoPKcC0cxhNpNbKq6KyxZW+kviied7b5Gimiw
	 OfbRMXkFWWU6wJmkA0wZTSSnxcANYKbUEHU1FZdt4gXL2X2eeDnlreKybsh9YVh/TRASo
	 sdOT+Y5c0jYtzjyDu5TX8JtY5OlNH/Kf6yuq1M5vAmAitSqj4lopg2dJBwGgc8tUhY9Sk
	 7uMq49lIzSFrRXyq3hPaseLcdpzt9lTq58nP75hdHyuv+X5wyZa3sF3S5Ntgik0jPzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FD3606A32C;
	Fri,  4 Dec 2026 00:33:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B15721F00A1F;
	Fri,  4 Dec 2026 00:33:21 +0000 (UTC)
Message-ID: <cd49bd7a-e76a-4e3f-a4c7-3610cfdb5887@linux-m68k.org>
Date: Fri, 4 Dec 2026 10:33:17 +1000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] m68k: mcf54415: fix ColdFire edma-related issues
To: Angelo Dureghello <angelo@kernel-space.org>,
 Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, imx@lists.linux.dev
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
 <20261202092645.2315294-1-jeanmichel.hautbois@yoseli.org>
 <ca3eb21f-8074-40fe-a1a9-0269ab60ad9b@kernel-space.org>
Content-Language: en-US
From: Greg Ungerer <gerg@linux-m68k.org>
In-Reply-To: <ca3eb21f-8074-40fe-a1a9-0269ab60ad9b@kernel-space.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Angelo,

On 2/12/26 22:12, Angelo Dureghello wrote:
> Hi Jean-Michel,
> 
> regarding dma pool, i contacted you 2 times, personally (june 2026) and on
> the m68k list, with no answers, was not clear if you wanted to go on with
> this. I was anyway blocked so had someway to go on to fix edma and dspi,
> depending on global pool.
> 
> Just to be clear, DMA pool and all that is in this patchset is
> written from scratch, not looking on your job at all.
> I did it from scratch to understand this global pool area and being able to
> fix edma, i can keep it locally.
> 
> About edma, i missed there was something ongoiung on edma too from your
> side, sorry for that.
> 
> I have no much time now a day except late evening for some development
> so cannot guarantee any collaboration. Also losing some enthusiasm to be
> honest.
> 
> @Frank Li,
> edma driver is actually broken due mainly to the issue i pointed in patch 
> 10/10. Please have a look, an endian swap was missing there. 
> Please disregard all the rest since there are some overlappings with Jean
> patches that i missed.
> You can keep patch 10/10 if you want.
> 
> To Greg: please disregard the patchset fully, don't want to overlap on any
> Jean-Micheal job. Just know that your readX/writeX is ok for me, fix you
> did on dspi and edma are working,
> but the fix in 10/10 is needed in edma, unless i missed any recent fix
> (not rebased from some days). 

Thanks for your efforts on this. Follow up seems to be that if
you can you should move forward with this. Maybe a v2 to address
Frank's comments.

High level it looks like patches 1 through 6 are m68k specific,
so would go through the m68knommu git tree. Patches 7 through 10
should go via the dma maintainers.

Regards
Greg



> Regards,
> angelo 
> 
> 
> On 12/2/26 10:26, Jean-Michel Hautbois wrote:
>> Hi Angelo,
>>
>> Thanks for picking this up, and sorry for leaving your September question on my global pool thread[1] unanswered.
>>
>> Part of this series overlaps with work I posted earlier, so here are the links for reviewers.
>>
>> Patches 1 to 4 follow what Christoph suggested on that thread: DMA_GLOBAL_POOL filled with dma_init_global_coherent(), rather than arch dma_map_ops. The ACR window that keeps the pool out of the cache is the part I never got right, and I am glad to see it.
>>
>> Patches 8 and 9 fix the same bugs as 3/5 and 4/5 of my dmaengine v3[2], which Frank reviewed in June. I never sent the v4, my fault again.
>>
>> On patch 9, one detail differs. The loop still clears the error with EDMA_CERR_CERR(ch), which masks with GENMASK(4, 0). EDMA_CERR takes a 6-bit channel number (MCF54418RM, Table 19-13), so for channels 32 to 63 the write clears the flag of channel (ch & 31) and leaves the real one set. My 4/5 used EDMA_MASK_CH(ch) for that reason.
>>
>> How would you like to proceed? I can rebase my 3/5 and 4/5 on top of Greg's readX()/writeX() patch and send them as v4, or you can carry them in your series with their tags, whichever is simpler for you and Vinod.
>>
>> [1] https://lore.kernel.org/all/20250121-coldfire-global-pool-v1-0-382a7235c2aa@yoseli.org
>> [2] https://lore.kernel.org/all/20260625-b4-edma-dmaengine-v3-0-44be00ace37d@yoseli.org
>>
>> Thanks,
>> JM
> 
> -- Angelo
> 

