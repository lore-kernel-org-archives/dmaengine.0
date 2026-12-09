Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815064;
	b=cjPqQXgH7JLv7brza/bvM8zYjM3/ihj7Ce1zGVbEvQeTiQHTcF2sYuoFzKepLXeq9Qmn
	 jDZz3ZM0xYecWfYg3O9P4bonFSMexN4jdotRELVzJr3XDb2YsdNc1JUgvs6uP22+HxW7+
	 oebqpgGhEclKasfQI3fiCqakfVjwrvFqDZ4JYr1NBLV1iBuXnRjxWhQm6eB0eIemJo6u3
	 CJDTM61b3DiqS4blrZ/6Xz5/2OYfoouE/nihHAKOasfC7OR2l0C+Q+Xqv8k3OYoFW6/Vz
	 Qvf4wuZFSQef19+LvHFoJZs9xumX8l7QjTFmDWIzYaqLDoIFw788V5P4liBR9pzLgVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
	b=i7bBC57uIJd+u2UBsj2YgT56s9gYVHR31z7bNzfUM0SKwnp4LiSaEaQBO1jh8ZEpsh76
	 HS7hzpeM6Lega2dahlvpEjXDpFfX9Ol4cHKj8zCdTWwHMMNCueAJCVyCsRXEGeTT8B1i5
	 U+H2c9X307YCeyZs68QTgjc3BNo1WizKhU+pLCeaptKE24QPsB4WJ2H9Kl3n+vBhtO4IQ
	 wJorp2hIXq4+ocZMMzjoKB3VTMrum5sZHeqZyxMt/xI7wKyAWdqYxcTgDfwdukJMJ8Ffh
	 L1S6ejD9HSsmw8csV2zqHJz7DnDasoG6nt6d698fnID3XmNqxNTxSI7sNC2AHBc8oyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIQ+fNiz;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808E0606A32F
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 11:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIQ+fNiz
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so549146f8f.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 03:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815062; x=1797419862; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=aIQ+fNizfgE3CgB6xmiZ8OHoOFxvmNi/ehnMNI60lEOOccZ6g8fszWARZCw+v3+wAC
         rFKJCOHHEZumAE3OJDFD8qn2jI+S8SPfi64cZmo6Nb8yYnatbEAabbkR/ez0PdxkfhGc
         KQ2QAGsv+IURSycUBquA4s4/jmn+Q4sXcoIuOe9mqP2tD2tkvKw/TxcU01rm1vX4MfWU
         wiySe5umwSb1SiS/hS6osEXhBkUEwaMGHEQUy0zuaaz1xDLSqUdj6MChvS9Z+SR/3qgH
         4m2wSCIGVlIETgJZfAuQXFkGSLOrpMEetyBpw01rT5dbfsSmfHWLziXlOgTghB8qG+PM
         zztg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815062; x=1797419862;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=N7okp9Z3rKbQQDXyvhnMZ5CchhWzhRhsZC3/IeNjvNq3vted1brQHiE+27PsnLDe3j
         Dj8kgv+VFyRuL/VdaMHS/BeIiIZBtMA11vtDSlfYAWBcf5jv/nq1nQEsp1Vz/tZL0TOY
         X237aSy6g79Sa2EnjgvmRjU5hesYwI8iu7x9tN4Z7eDgWTPHXPqtLpwmXaEbFq+Zoxq3
         AJoidKpHFBUN+mhIb4CxS3S7xRdO5uuDN073WeoiEgIJ/PuIs04EaWLL21athr/p2Yj/
         FwdoERXbD1VxfPOuAXagRxFFUjFQk4qA3fB4aDbOi7R1R88iWWYcK5oQzslQ8Y4eqYsr
         BO9w==
X-Forwarded-Encrypted: i=1; AL+hErFXq9HFb++B0jEU9QQu0vsZ2tmyStXN6sbB/UrVweo6c6BRbah9L3URJK/5PkdzrcH4Jg5A1epJcME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz1CLcj7b2aa7JWazjalgxTN5z0zRyTpuPhdlj/N6Sm938zES2
	VliFjuS3Jm5g1yWY6YZfdztW1gyL+1dDFGpSDrLYewlrHXMyeuwu8Vt9
X-Gm-Gg: AZFdTZdLPKUT6wdkLdqOy/bImFFzb+H/eV+IK+k2lhw6UVwsVDZ/o1lqIjNRyaMZHfV
	bpzk8/MV/i7JqvdHrwpiOGp2FeA1gG18pmkdUpZ5XDLXfKWRVC4A908Vo+7Zhfxc5V9JukJIBlv
	/jx2HKfzAZ7KjevCPEVRxJ9y2Bzpf23akjACdJok/U5DsnXQhDWjW0kf6L3hAuC/VnQrVXg0WhL
	or5dOGYT+JLRhYTKUD3pY+WMLru5dPpsob1soJ75S6ikf4q9LVa3VXHYx0sIUkVxCegzDf4pUfh
	h4UOnvEb10KyZxB3ffD3hY8YLYsoL4F2+Y3f0SAESycSR0WEPCldvDlyzczF8cdwl8lHgXXlR1i
	c5s1GiFqFdshqOT2LzRij5AD8/1x6Tr4X+eEGNQ7QZuswyhxTK13PcQrfXgcGLfgrIrMmprYUY9
	2OxUDfRfD7F0+ilnGm91H6eYJj688stTegbpXM12aOtyA1ODEJtIv48yRJ1B12HgGUHMVSeSM+S
	G6mTJaus40mjX14UvmAldGdmzKLyQU4px0eNU2kA+ZF0cJrCMQtQ1vFZZdIkwJgRrCzz1+VfqkH
	6N9FbGNMAr5b8fHY+TUh69CQqU2uqWE2ZYOBpHeH0aaxZqYwckbg7IpycAno0TX1
X-Received: by 2002:a05:6000:18a3:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4e04034f62cmr6606671f8f.3.1796815061760;
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm5626043f8f.39.2026.12.09.03.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Greg Ungerer
 <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, Frank Li
 <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Sashiko AI Review
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 09/11] dmaengine: mcf-edma: fix wrong BIT() usage on
 u64
Message-ID: <20261209111740.1995ab4a@pumpkin>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
	<20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 21:35:13 +0100
Angelo Dureghello <angelo@kernel-space.org> wrote:

> Fix wrong BIT() macro usage on u64.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
> Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---
>  drivers/dma/mcf-edma-main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index cf2048bd77bb..82fadfe4552b 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
>  		return IRQ_NONE;
>  
>  	for (ch = 0; ch < mcf_edma->n_chans; ch++) {
> -		if (intmap & BIT(ch)) {
> +		if (intmap & BIT_U64(ch)) {

That is going to generate horrid code on 32bit.

>  			iowrite8(EDMA_MASK_CH(ch), regs->cint);
>  			fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
>  		}
> 

I also can't see what limits n_chans to 64.

David

