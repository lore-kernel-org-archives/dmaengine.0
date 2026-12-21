Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.191.154.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894490;
	b=gMSMUUC1pdZ+0KxtyGq+lCSOYDofh1+3xJiLMzD+qusA5WlK3kNsUmy0mkm/0E3FUIVj
	 FblqIfZjKH55DJOV6O1NTzYn/BkyxRXs9SnqmxSq4bh80+REwup4LL0WwyHCvmOACYo+h
	 KoQRBAFmCFgxAt6LCWH3SUpmjBPZvmcXRbJsimUhXf2iWW+DUMBwdScErWCgD9mvOh/oL
	 zwW2oSydOFfOxGsHpyt96BxFiVMUMAbQhS7fWGktgHUk6T/YgJ4JLWKZVMdzRK8TfAm4K
	 No43aMNsERiRgKupxS/1OgucDYc+gF39MaP4vfV0h/lt/JhcbYnHCklIZOuYSrC7lag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894490;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:Subject:X-SA-Exim-Version:
	 X-SA-Exim-Scanned;
	bh=ow7tP1KsnCqhiSwqbB9Jj8n7TcGCUInGdpfyOKESzUg=;
	b=IgCdCSmiI9pToD71s69WnBUUpGSSX+Ug75uMe6Tc6+uMOaNau/7ZE4I4VFuQcDQbsGJd
	 oPuhsgLVTjON4FOgfCKY0wFRZKITOOcIbMbn5iMxfdFmwmMd4ZTF6mZp2WUegDS6Nc8oh
	 bgjenDUxAxR4sH9h8aHgnLaD6mwNmxdRP9d2TOWfRRojqtgN+hC2ADZx5EHGk4yCty0+h
	 Ca9DOzXklqeOFTbBEg7PWh5d4eFSnlCzuOx/QmrCtQMc7q/BUwVYHfAjYfhqzRBO9k8Tp
	 LyVpFeEZYOjA3jh6R1DHpz32PNpETFbMhTLPF5ogaHNBBTvupQGwBniCzRV1ucwS8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deltatee.com;
	spf=pass smtp.mailfrom=deltatee.com;
	dkim=pass header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=YAiwl5uz;
	arc=none smtp.remote-ip=204.191.154.188
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1543F606A31A;
	Mon, 21 Dec 2026 23:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1543F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=deltatee.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deltatee.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=YAiwl5uz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
	MIME-Version:Date:Message-ID:content-disposition;
	bh=ow7tP1KsnCqhiSwqbB9Jj8n7TcGCUInGdpfyOKESzUg=; b=YAiwl5uz0o5tiaELzsPS+oRUhQ
	4eyDxT276xxyGYUpaE7n4ihq1aEV2Q33jz4s+/now2P1GLWlxE1x26jfiZD/JPwVEvPLato8ntcmZ
	WFNoPO0JtnhtzDUffvMUkggLBAnV+NwDFFadRVREJgN0eEsA1td0u53x8ks80X3AOCybGraYlijJk
	J2/QZNgfC3XkbOoN6mAwNc9rpz/gHEreCJWSHTSJ97wY6+L58v37qV+vr1UeFR/RDdAJDsza7Z6jb
	kVuafR7BLx97LcmF3b853zZI7uENtg3Z/20ZZQBqT+kVcv/hHEHG1UtSIVAEA4qxKR5MopVw1vEQY
	zwlfQpXg==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
	by ale.deltatee.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <logang@deltatee.com>)
	id 1xfmUB-00000002W1y-04og;
	Mon, 21 Dec 2026 17:08:08 -0600
Message-ID: <081cef3e-1f9e-4e19-bd24-eb5ae4d087ed@deltatee.com>
Date: Mon, 21 Dec 2026 17:07:58 -0600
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
To: dave mad maxXx <davemadmaxxx@gmail.com>,
 Kelvin Cao <kelvin.cao@microchip.com>, Vinod Koul <vkoul@kernel.org>
Cc: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Content-Language: en-CA
From: Logan Gunthorpe <logang@deltatee.com>
In-Reply-To: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: davemadmaxxx@gmail.com, kelvin.cao@microchip.com, vkoul@kernel.org, Markus.Elfring@web.de, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Level: 
Subject: Re: [PATCH v3] dmaengine: switchtec_dma: check ioremap() return value
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)



On 2026-12-21 14:56, dave mad maxXx wrote:
> ioremap() can fail and return NULL. Accessing the device registers
> without checking its return value may cause a kernel fault.
> 
> Return -ENOMEM on mapping failure and reuse the existing memory
> cleanup path without attempting to unmap an invalid address.
> 
> Fixes: 30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware
> initialization and cleanup")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Looks good to me, thanks:

Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
