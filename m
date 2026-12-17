Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501930;
	b=zJmEURXzS9m0UlTngJaaQRJ4QsZIGw7cQBYMhWU5DDWC2eeasMxiOJUUcTKlGXzk82pE
	 7RLWat040N92ZYUqeivh1Al96yGnEDV3qjnPlttz2Z/Tt+c5Kb39WfkJSnlebuvQZu56S
	 LG8WvflfxjxfcjZeXn98USjinkm6K4Fg3ir5aIMJeVuh2rcYX2tisHtzJsQqYQC1GjE+G
	 geOWuh3gMaK4Z5oKgLTdwvkL7PSi4BjS+x4htt9j7fkHeIUOrNorqaEpA7WlPlv96bvvo
	 kJv4mKuu7CJySQFtIGe5x7Ano4bfvKce3nSU9WXTbm0ylcNr5KcWltN1F7C8ahsITLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=hWr9qx2hvZZeA+lqLH49+un4yO8AWYGx6OOy6RfCsfXQdoBCAaY+vWXcERGSut2b2U9m
	 KDtIznip5Xqd8eUjGF4w+Yw4OsU0MFHJPkNMMrMm8Ay0xUAjtCthSxgM5S9HAzwHRoABr
	 Bn8JCsV1BTsTq4nKLwRXCZ58+3aR7G8/SgS8cgZpk9s74kEtqCrLddrbRtqlHetlpaaSF
	 b5Scu0BXPWAFB41b+/lGqqVYMF2MKA+1tgFuB95HRvWXiCIRt0nkuKl3lOAaA7v9HJm5S
	 VgB3vRBpj0VYzcOlpGjZH3BPH57YfRBrJ0ooF2REbiwgJU7yhYhLu08G4Lx720dzQ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996ED606A339
	for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996ED606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so332093f8f.3
        for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=l/D2TC4DhvPcU9z4QO0ZGYS9bKKZwQOcYm9aSTpPbEZQ6DBbFPcFEyakOhBNIBRLBA
         VWkgfloLkblleD5XEYE52u6In1S+ppAZBpjcKow+7SvNaYcE6hS+rCFU0mi6v6MWarmV
         B4q5bizoY/Tm9IMk8SMXLDuS3n+M9No08PVZD2qGm1yJYrcZ0NJaixoVgYFlALBx7EFH
         ZEfUMiO192rZHQKiH2fQOeAU4NH/Dw2fGnDxTCT1gQF4eu2u6VC2bmy1NUUpfSTkSugp
         gt0mezrZyl8qnzunpNr2aejPOip7p/nRftUbGx4pT2A81AM+bVP9Hr262/a3nCpX6mZM
         Jcxw==
X-Forwarded-Encrypted: i=1; AL+hErE5lPlYuwZKLDg6+Rzn76+WMQ/nAQR/JEv2wAX9f9FB0undXPhQEb2hGP7wX9HW5TweOVFPBifhdkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq4NuUjH9MiZ8RNjSwdo35C0azFBxVUm7FCxfYGdenSY0ta4gh
	ySbIfIrS9/GI5jq3/BFonHP4lwu3EcKrgi1UYO5pbX4o+28kpAtfXUmK
X-Gm-Gg: AZFdTZcUpQiWhaZEmVgLE87o/JN7nepns9lXuJu3m1eouWrfPNQVl4lbLjtXYE9oAPe
	lY3EVMYQXAvNWgPLQvEf0kxHdQOkAVqAZw++RUIQUhiHH51GsJWRSHjfk9KEOG665ZsvxSFIeKG
	x2eKQjWnMJv++rBwCjwYQbbCGGHxXtW4iaKK2v/T5zJ0Zn0uPWAd8/MmQh/lPIqVQIkphb0MhLO
	awO/geadLffLJyPMbZGJqyzEDcOrlo4VcVbTGUvCRkGOxDmw+PqxV5j/XXecHvPMGaWkmLQSQaU
	NZlkzRHWJHaYgRn4VaJuoDpmDyDVuBmZZgAToXal5wAFAnnJ/VkftFKHn+ha16T2Hi08LnkzyFt
	6bvzdNovdGKLho7YxL1926PN7Q+LqQ1nnSKsoS5FLqQf8Wrbn3O7P6/EKFKyvwuI80JDBqRB7Tm
	AEGKhUs/uaoktWVUr2xnI+daTlC1qGMab72nF4UoPxLv8clwLbMVB1TW/dkCyuvM2NwV7eXGmiq
	+m2at3i7iZD0K+M8Btl8nzVJD4VyHu7VNjG/dDFLjjPLwL5W2bwjkUOjKTjtUb96S3RrPXeKV3x
	SKiByvIX1ZbCR+DcwB867dxKyZ63xefhSxJC8EOb34xD3k5P3RJ9fU+bAju1qJB0PHP7EmPN7bs
	+hNIYt+cExV/g5ybBi5ycs+6sliQJQeh1JKsENdxheV57X+BSSwnr1j/vx7W2nebHQ1cxPZqX/i
	L4PLb8FYlku6hEUg==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


