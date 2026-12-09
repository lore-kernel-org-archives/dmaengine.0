Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830910;
	b=VeShPfo7BdMQIiWGgCX99DVW366K7KFqYxiE6N/wtUXhk/UD9WJFc1Nny83LP4Yf/ngA
	 UInNhGLtuMFCfg/MVK8wS0SZeZ6ZNdnFWHsN2mWMNUNYd+vvQ1FnbX2/b2YZfszXoRyc/
	 TwZPrRgwd2UwtKXCILdS3stO6+weXjJrz1p+7PgMROv+7nRWGnt7hSPxqTMaTargsAmzi
	 1++Yjf8mdwsBjiCnyYp+uQjlnF1ccpyX01hyZJK/UcXfM98gynCgVjoosWfIbA3ubIO3b
	 IhMjaj69ku/g1K5OKlJSDh1uWl70d/DTWu7wLrR8XZ+dnoDs24wrKiecvMKRUPjVr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830910;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GMvVYpOBkE68+COmWo1807rpUMeV31jc7tjYU7Wdkh0=;
	b=0UMOHNDiDR6c1JlJxrD/TZgaQOw++Vqh/ww23pwv2Ih6Nzs7WC/YGHyfVN0UTEpGjDdr
	 AZAajNQonzcRMVuLn+X1YS/rxomvM3VsTPWKVZhjt7E1S2rBQ1MmThimJDpG1pwEw+b3K
	 OhYrKCQPK6hJlVF4JTBEQeH0IaiK4aGV3AnJb9379GYAsHSa3d9Xtu8bcXRCESI0dBa6J
	 /AI4aw25gNWtT+8T/w4WD7Z96ofIJg1XIaoWEAihUJX5fXYywI67b4hQlER+N51v7PS+T
	 6rJm9BHqgW+bqzBUIm0VdwBq21NxsesGcM/pXQGu1kBi5CTQTjI/qsJAcbqaIiFjKdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kbCUmLUv;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5165F606A32D;
	Wed,  9 Dec 2026 15:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5165F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kbCUmLUv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796830910; x=1828366910;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=GMvVYpOBkE68+COmWo1807rpUMeV31jc7tjYU7Wdkh0=;
  b=kbCUmLUvxLUruhYgN5ltuBGER/iQ9W2jxxIstVyZIh/zMPRj3rj8L8RX
   kUwiB3j08a4PyPyGgZ3NZU2Hda57UGGB5P8ZqDOqYuTYFIjVgNU+hoB1f
   1YsrkwrSuLZ+bQdVfapSuZn/trNXO5Ss8AZVw6KFCv3D6AEqfqCi55DCv
   3F+qt/XSTyKMsre8/tjXcOGVbT02AT+iX5IDOqPH3GYyGq6+1cvB2LEiO
   /b6OypVwXyRudNc3Sjy2wHnNIKuwFDp/aeGDQAsW6oLsIU4LMDDt2vSx2
   MBVkwQjHbAY2ZmSFEBq60kCMLHcrUYCmU+OftQuelKF9dXzt2rLFka+fX
   g==;
X-CSE-ConnectionGUID: klmzBOhxS2SalZTUiG6+Tg==
X-CSE-MsgGUID: BdLVeFQ3Qkylmpkp7aUUNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5746528"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5746528"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:41:49 -0800
X-CSE-ConnectionGUID: vwFP7Il/T5CR2CaP1bYlew==
X-CSE-MsgGUID: Q8hg5EKfQKmRRfi0g2Ywqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17244265"
Received: from ssimmeri-mobl2.amr.corp.intel.com (HELO [10.125.108.244]) ([10.125.108.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:41:49 -0800
Message-ID: <2efcccdf-6dbd-48b8-adf9-1299a632bf13@intel.com>
Date: Wed, 9 Dec 2026 08:41:46 -0700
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
Subject: Re: [PATCH] dmaengine: ioat: reject non-memory BAR0 in
 ioat_pci_probe()
To: contectforbusiness@proton.me
Cc: "dmaengine@vger.kernel.org" <dmaengine@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <9Jb7qY-A95HwYYMEqnbWO3VxkdYe6OOPmzpz9gz8RnTzSTr4gDxaCpEjCqDydRlYAKgQKKbjOTih8yWkYrOqJuaJfeHgx1sXmRwDcKJw5_8=@proton.me>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <9Jb7qY-A95HwYYMEqnbWO3VxkdYe6OOPmzpz9gz8RnTzSTr4gDxaCpEjCqDydRlYAKgQKKbjOTih8yWkYrOqJuaJfeHgx1sXmRwDcKJw5_8=@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/9/26 8:32 AM, contectforbusiness@proton.me wrote:
> ioat registers are MMIO, but pcim_iomap_regions() accepts an I/O port BARas well: pci_iomap() then returns an ioport cookie (port + PIO_OFFSET)
> which the raw readb()/writel() accessors dereference as a pointer.
> 
> A user can bind the driver to any PCI device through driver_override;
> when BAR0 is an I/O port BAR, the first register access in probe faults:
> 
>   BUG: unable to handle page fault for address: 00000000000101f8
>   RIP: 0010:ioat_pci_probe+0x89/0xbc0 [ioatdma]
>   CR2: 00000000000101f8
> 
> (0x1f0 is the I/O port, 0x10000 the PIO offset, 0x8 IOAT_VER_OFFSET.)
> 
> Reject a BAR0 that is not memory-mapped and large enough for the version
> register before mapping it.
> 
> Reported-by: syzbot+79a6b3f7a8df01f58774@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=79a6b3f7a8df01f58774
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

Does this address the issue?
https://lore.kernel.org/dmaengine/20261130162425.4155575-1-dave.jiang@intel.com/

DJ
> ---
> Reproduced and verified in QEMU (GitHub Actions, kernel 7.4.0-rc6 at
> 36727e33dc6a):
>  - baseline: oops in ioat_pci_probe, CR2=0x101f8 for I/O BAR0 at port 0x1f0
>  - with this patch: probe rejects the device (-ENODEV), no oops
> CI evidence: https://github.com/thisisforlearn/kernel-bug-hunt/actions/runs/48327644004
> 
>  drivers/dma/ioat/init.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/dma/ioat/init.c b/drivers/dma/ioat/init.c
> index a57024c..9ec311d 100644
> --- a/drivers/dma/ioat/init.c
> +++ b/drivers/dma/ioat/init.c
> @@ -1355,6 +1355,17 @@ static int ioat_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>   if (err)
>   return err;
> 
> + /*
> + * ioat registers are MMIO.  pci_iomap() returns a tiny ioport cookie
> + * for an I/O port BAR, which readb()/writel() cannot dereference, so
> + * refuse anything that is not a memory BAR0 big enough for the
> + * version register.
> + */
> + if (!(pci_resource_flags(pdev, IOAT_MMIO_BAR) & IORESOURCE_MEM))
> + return -ENODEV;
> + if (pci_resource_len(pdev, IOAT_MMIO_BAR) < IOAT_VER_OFFSET + 1)
> + return -ENODEV;
> +
>   err = pcim_iomap_regions(pdev, 1 << IOAT_MMIO_BAR, DRV_NAME);
>   if (err)
>   return err;

