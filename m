Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782388;
	b=UO5ckfoOsbDa+MFcSiLbgl9b34u4fXorOCh6ZGm6mdViAvXbTyVEPw/o4yvhbCFS06OI
	 SuRXqXsyqHh0Lchk6A2dRxTyM0QTACAGxCtwPcyjeRAQp/cIg1k2acJbJokj8K5dFV8uS
	 EWTzAxTStKQ5nqo61+02Q+VU+tC12WIeHuUqHAtz5qHDJI4ZHWItFbOLVEFVYnO3rOuBY
	 GXKO2ojwQ3u2bYa3KGnFBohBvL1VEozDRrL4PZ9iOZ7/p5K1rS5oe2F1vP38MnAbx5EqO
	 PuUEBnoI5FQrMfOOsIwx862M2XIp63XxZORvIM2nhMHttrftZNsxZH1ggbDw5QzDh7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782388;
	h=Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dXF5JkBuEIG4/YnIui4EnpwRzFXijlbiHsFAHbEyYDg=;
	b=J5mWwhXRIatpAwLzIMblkBqcPQiRHiwmftlga2kBOmbazD1Kq/d44wKmAGtLAvB+2kiM
	 C10CRbzmjdsL59DYYDwo+q1eiHQ0itYFU7WFJWw4KKGPkRNgafSkqICjwv0wJ0yUADijp
	 9p6l2n3KMneHFo32tf5BdJyvDKy9XNsq5vz3j7v68Im/S/Pufs+xRXWLLJF6Pbzal7tvk
	 6QgIqozFkaE1aKDG+zHcbXTJ9u4mv8gpa2nLD1CfEilOB0SZTwkxQSnCcrXS2MT8zX32V
	 WiAVLSLyEvfJVWMIJZC06W1DXunagot2gSa4VUc36RDkQzyA8d1RIPzJjaMvF4noMuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB3A606A31F;
	Fri,  1 Jan 2027 05:46:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15EBC1F000C4;
	Fri,  1 Jan 2027 05:46:25 +0000 (UTC)
Message-ID: <9479ee04-9c5e-4e2e-aebd-94c6f9907517@linux-m68k.org>
Date: Fri, 1 Jan 2027 15:46:23 +1000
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
Subject: Re: [PATCH v2 00/11] m68k: mcf54415: fix ColdFire edma-related issues
To: Angelo Dureghello <angelo@kernel-space.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 dmaengine@vger.kernel.org, imx@lists.linux.dev,
 Sashiko AI Review <sashiko-bot@kernel.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
Content-Language: en-US
From: Greg Ungerer <gerg@linux-m68k.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Angelo,

On 9/12/26 06:35, Angelo Dureghello wrote:
> Fix a group of Freescale ColdFire edma-related issues.
> 
> This patchset has been driven from the following error:
> 
> [ 5.520000] fsl-dspi fsl-dspi.0: DMA tx timeout
> [ 5.520000] fsl-dspi fsl-dspi.0: DMA transfer failed
> 
> A sequence of issues was causing it:
> - ColdFire mcf54415 dma support has been disabled since couldn't work
>   properly, due to the default ACR registers setup to have a fully
>   cacheable (non-coherent) DDR memory,
> - as a consequence, fsl-dspi and other drivers using mcf-edma driver are
>   not working anymore (error above, and other similar),
> - additionally, some other issues preventing edma driver to work has
>   been fixed (some reported by Sashiko, except for the last patch of the
>   serie).
>  
> Together, some minor adjustments in the architecture (m68k) area has been
> done for the proper "edma fix" purpose. 
> 
> Important note:
> this patchset has been developed over (and depends from) the patch:
> Greg Ungerer <gerg@linux-m68k.org>
> m68k: coldfire: fix non-standard readX()/writeX() functions
> 
> Link: https://lore.kernel.org/all/20260907134037.1855408-4-gerg@linux-m68k.org/
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> 
> ---
> Changes in v2:
> - Split clock enable and id_table setup in 2 commits (now 7 and 8/11).
> - Improve commit description in patch 10/11.
> - Link to v1: https://patch.msgid.link/20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org

The ColdFire architecture parts (patches 1 through 6) look good to me,
I see no issues. I am happy to apply those to m68knommu/for-next when
this merge window closes.

I am not so sure what route the dma specific changes take though.

Regards
Greg


> ---
> Angelo Dureghello (11):
>       m68k: add DMA global pool config
>       m68k: add DMA global pool setup
>       m68k: mcf54415: add defines for DMA global pool
>       m68k: mcf54415: add DMA global pool initialization
>       m68K: mcf54415: rename mcf edma clock name
>       m68k: mcf54415: align device name with clock name
>       dmaengine: mcf-edma: add platform device id_table
>       dmaengine: mcf-edma: enable module clock
>       dmaengine: mcf-edma: fix wrong BIT() usage on u64
>       dmaengine: mcf-edma: fix wrong error handling
>       dmaengine: fsl-edma: fix missing big-endian swap
> 
>  arch/m68k/Kconfig.cpu            | 14 ++++++++++++++
>  arch/m68k/coldfire/Makefile      |  2 ++
>  arch/m68k/coldfire/device.c      |  2 +-
>  arch/m68k/coldfire/dma.c         | 30 ++++++++++++++++++++++++++++++
>  arch/m68k/coldfire/head.S        |  5 +++++
>  arch/m68k/coldfire/m5441x.c      | 11 +++++++++--
>  arch/m68k/include/asm/m54xxacr.h | 21 +++++++++++++++++----
>  arch/m68k/mm/kmap.c              |  5 +++++
>  drivers/dma/fsl-edma-common.h    |  6 +++---
>  drivers/dma/mcf-edma-main.c      | 39 ++++++++++++++++++++++-----------------
>  10 files changed, 108 insertions(+), 27 deletions(-)
> ---
> base-commit: 36d2d9084e75ecb2a4412766151856fab7a7686d
> change-id: 20261201-wip-ks-stmark2-dma-fix-24a5931bf6d2
> 
> Best regards,
> --  
> Angelo Dureghello <angelo@kernel-space.org>
> 

