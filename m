Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.191.154.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955074;
	b=OZtaFio1RFo0GPuJtsIdiuChcC6FL8eniI977BVbnMXxPIR94TZOTqdbWSK/PErSU1LQ
	 h0hAytgDzyaV78eomnvjraoWi6hLvnGUwCO9EeMVsv7uEhPEG7tYjmv1xxhBp8yOD9VBC
	 G/MBdNOXMARTGjHUOr+44g1nQfBNsEoXdgOu3Ajev4RrybWbO7QFeSD+crVwVJSqNa1b0
	 4V1JLR6x/pMZ+aoeX6J87ct5rkG847oBS3e5yFA5YxVCbLfRa/lEelEd34KET9QncZQHn
	 +EcKqmFkJGLxfX5StcbbQ324dxUEzZG8RFFDFt40ZdWA7F9DN736VkD/2cgMT88tvmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955074;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:Subject:X-SA-Exim-Version:
	 X-SA-Exim-Scanned;
	bh=3q5K8m1fUbBjNRlkvJaAs3/JEWjdVfQW7jVh2QslvZU=;
	b=J20B/oqjlvGnPNg3BFYIQ/R2rDnXOtFQ/KHsxNq4GeuYYN5h8vdfe6Dj5j7qum1b30ez
	 JLSNir3lXyM8EVNRr4MhpHCxko4yoTpqncakJE7aICV/zQTBUtuQ+EaSeFBwaijtVtaot
	 K4gVW64TNLGpxNNz8ciwwAaA4y3WSMKKB3zfIXKW3ZyjBPsx3jVc3+WrEx7TjGgUhBk93
	 D8eq1xj/olB5sU+9fI1/GinfjlxJQyIjGJa6ojn1SHQns1aI6Jvl7cSZItmNw9Xr6BGkk
	 tiW89w3ehkHN0mVu7KWP2WywDzZ2HF1aJetl/rGQ2HrAb0C7vzTHOKo2b2bg8t3PXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deltatee.com;
	spf=pass smtp.mailfrom=deltatee.com;
	dkim=pass header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=DBOfvydN;
	arc=none smtp.remote-ip=204.191.154.188
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B93606A333;
	Tue, 22 Dec 2026 15:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B93606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=deltatee.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deltatee.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=DBOfvydN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
	MIME-Version:Date:Message-ID:content-disposition;
	bh=3q5K8m1fUbBjNRlkvJaAs3/JEWjdVfQW7jVh2QslvZU=; b=DBOfvydN7RLKBNd1l66Ecbig3E
	ONOyCsakU/P/tNTrtIQXjl25+TDNhO7blLQhmp2q2p+X9Gvo0Sxih+kxtmrq/A49U9hJEnNbVR7hl
	d1lR+M9YZlUpn3LYCdM0JGJ96gr0WMkk9optxlLnQgKK+axzRFMN2/6qJSsdNLs4rqYz7t6uZwyZa
	rHnI67oBB9ky1wnQOA/qHtX+P3Yf1OSkXJrI3l6SGcmkfo2QL1KVWJjQdXTUu9SA3QnevlijULlEs
	6AOx/ygVmXFaHR2HOXOsEokqwQZFd0z2uUuuYaKmBQ7KhSFUTUMEp1YmvE84yrBsgwMTXrGFUw2Id
	XqJIfTZg==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
	by ale.deltatee.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <logang@deltatee.com>)
	id 1xg2FK-00000003HZX-0HBS;
	Tue, 22 Dec 2026 09:57:52 -0600
Message-ID: <a0d0c439-3fb7-4d2b-8e45-5dca5c875b15@deltatee.com>
Date: Tue, 22 Dec 2026 09:57:40 -0600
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
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 kelvin.cao@microchip.com, vkoul@kernel.org
Cc: Frank.Li@kernel.org, george.ge@microchip.com, Markus.Elfring@web.de,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
 <20261222133447.3504-1-davemadmaxxx@gmail.com>
Content-Language: en-CA
From: Logan Gunthorpe <logang@deltatee.com>
In-Reply-To: <20261222133447.3504-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: davemadmaxxx@gmail.com, kelvin.cao@microchip.com, vkoul@kernel.org, Frank.Li@kernel.org, george.ge@microchip.com, Markus.Elfring@web.de, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Level: 
Subject: Re: [PATCH v4] dmaengine: switchtec_dma: check ioremap() return value
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)



On 2026-12-22 07:34, David Maximiliano Hermitte wrote:
> @@ -1283,16 +1287,14 @@ static int switchtec_dma_create(struct pci_dev *pdev)
>  	chan_cnt = readl(swdma_dev->bar + SWITCHTEC_REG_CHAN_CNT);
>  	if (!chan_cnt) {
>  		pci_err(pdev, "No channel configured.\n");
> -		rc = -ENXIO;
> -		goto err_exit;
> +		goto err_enxio;
>  	}
>  
>  	chan_cnt = switchtec_dma_chans_enumerate(swdma_dev, pdev, chan_cnt);
>  	if (chan_cnt < 0) {
>  		pci_err(pdev, "Failed to enumerate dma channels: %d\n",
>  			chan_cnt);
> -		rc = -ENXIO;
> -		goto err_exit;
> +		goto err_enxio;
>  	}
>  
>  	swdma_dev->chan_cnt = chan_cnt;
> @@ -1329,6 +1331,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)
>  
>  	return 0;
>  
> +err_enxio:
> +	rc = -ENXIO;
> +	goto err_exit;
Sorry no, this extra label that just goes to another goto really doesn't
look like an improvement to me. It complicates reading the code and
complicates the patch. I think the pattern of setting rc then goto to a
clean up path is the best choice and trying to optimize away has
actually made things worse: there are more lines of code, not fewer. I
really think we should go back to v3.

Logan
