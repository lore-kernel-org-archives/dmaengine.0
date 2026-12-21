Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.191.154.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874065;
	b=ZRlnhVRzyXnhv3zDWihy6tpJO0Br8CazhDhTKon3Dh2hSib/9BWjHIt1WrkGrmdbPHL0
	 d/3l6GUg8kMzJVtz2ouhGp0i9o7+EjKSi37v7/hCl9ll0BLbrqnHXrE3omKWa5+h0ILFL
	 fScEoMLackYXtVvvCBo0J9zDCtbFP48HUYDfXtjXdlKE9GrQLCSe9rcmAz5bBBGZKJ2vq
	 WStR3SSD2aNU4jRC0rpBLc7WY8qgiGmPmM3VTpeXIDdQk1hWC0aPntnpAKQPj3aRmk2ZF
	 SUeHRBeC+/E4wh+O35PO4UHxqMiBfr67IVy8PbBX23v0lLRiBv46JYwb2cqqNUDRRKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874065;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:Subject:X-SA-Exim-Version:
	 X-SA-Exim-Scanned;
	bh=Pq2TdOcfBLa+EvsMAlzwTBpnXHHwWp9eHTCUr9t9Mdg=;
	b=1Tb6Iwtw/Ra0zoInkGaRC5VUnvpOAOmQSuQ3ChiLfA5NOd2KqV6dU6w4Xl9Jf6c4TBM/
	 yWSf4PEP0/vzIJeJ4bKY+LwSatTTvnie3AzxnkkcaVhCcQXU72B9fftcDdx/h6qmDl6C9
	 FmjwzqPFmBvnHUR8l4NDXHy3Zhkr+nyxm6HVFBcxkXFNneH7QjMD+U5GKgFl86lmvL2lj
	 J16OcpI6kQJnBoKadZu0f2GA6bH+jc87SO4uyHiPj6Jj+DNfA/L8+Ifff+JW7iAqJwZ26
	 qpogLxN5p0YCVom6dJqE2f43adNU+9baqQcdL8tPJ3QuGIx2ry21GCJoAwHFRrU8qMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deltatee.com;
	spf=pass smtp.mailfrom=deltatee.com;
	dkim=pass header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=YJiZgEk7;
	arc=none smtp.remote-ip=204.191.154.188
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D708A60DEEC8;
	Mon, 21 Dec 2026 17:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D708A60DEEC8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=deltatee.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deltatee.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=YJiZgEk7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
	MIME-Version:Date:Message-ID:content-disposition;
	bh=Pq2TdOcfBLa+EvsMAlzwTBpnXHHwWp9eHTCUr9t9Mdg=; b=YJiZgEk7OZHdHZfYz94Q6/X2kD
	85DaqRD2Thpr6j8m6tlVn1HXuhLmnxKcXdoQOWklYYWuTCM26CrzLRsa/tH8eUMTKxJ2mE35g71bu
	PPoVLPTTmsNGOvxMqSlkspg7KQzcS5t1KBpXj3tjRolSWfHWKnPEFIL06brHHcUssm/0SjYm6RDv7
	DMQa1HSrppO2zRZBR+0oB2gG9EpfOmYayIy13/GtL9hEhVYX3KUO0LQPTJGVq8qO0CmULDIF+Wxzr
	phRLtfdD0VTCHGY1Tybgo1xlgp3H46bEgAYIu9c0A4ie2gSDRLfi1PUZ6kIJAFczYJQqxp1YZSepH
	cUnbzTwg==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
	by ale.deltatee.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <logang@deltatee.com>)
	id 1xfhAl-00000002Rd3-1290;
	Mon, 21 Dec 2026 11:27:43 -0600
Message-ID: <7f20ad62-db60-4987-b48b-60c44b8e5683@deltatee.com>
Date: Mon, 21 Dec 2026 11:27:40 -0600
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
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220122106.4009-1-davemadmaxxx@gmail.com>
Content-Language: en-CA
From: Logan Gunthorpe <logang@deltatee.com>
In-Reply-To: <20261220122106.4009-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: davemadmaxxx@gmail.com, kelvin.cao@microchip.com, vkoul@kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Level: 
Subject: Re: [PATCH v2] dmaengine: switchtec_dma: check ioremap() and put
 device on error
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)



On 2026-12-20 06:21, David Maximiliano Hermitte wrote:
> Fix two error-handling bugs in switchtec_dma_create():
> 
> 1. The return value of ioremap() for swdma_dev->bar is not checked for
>    NULL before dereferencing it in readw(). Return -ENOMEM and free
>    swdma_dev if ioremap() fails.
> 2. dma->dev takes a reference via get_device(&pdev->dev), which is
>    normally dropped in switchtec_dma_release(). If
>    dma_async_device_register() fails, switchtec_dma_release() is never
>    called and err_chans_release_exit leaks the device reference. Call
>    put_device(&pdev->dev) in the error path.
> 
> Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec DMA engine skeleton")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Both changes look correct to me. I would have preferred them in separate
patches though. Other than that:

Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
