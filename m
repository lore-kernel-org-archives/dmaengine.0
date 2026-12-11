Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024408;
	b=aNN9J8VNH9/t7NEBl1kHKtUNoGUNI7dAz0/zge1i0zdIE+MCRbIOdAzesb4uq5ufifIq
	 /iBU2sy35ktb90eY13UEr4yltdKAbDpqBW/OyoVsL4HlB2/guG2cUbhcknh8lWspsvhWc
	 e+AxQO2U9SVFl0MEkQ34q7unui0jW493sBBnwlhHBM0ZLMMiiBc8sje+y8qOdjtOFiOb/
	 J/bmeV5R84Z/CMmvuWSIxYpOkQbXvgLIvTQCF/ZhJIdN4qzgEchDf67AnJ4y58jnKYzGU
	 TG7qq3Tw1IWOi+zsF96gO/qfExJFbLufLFAAp+wHUCCLNreqz4jHFPqspNU3xnRIwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aYYWAOv4a12+GdaiftklqwznTmkibdPDLzdAoILWfaw=;
	b=b7NJSjHn14+HFSJHzQFEsxmcGlZ3ecMPHlAUML5zzlmmP+SJMASx6QIidQhmh/CYf1fR
	 nn05gWgYh8sA636sEk350LJDwfcnwKD+/D3QpGLtM3/UoK7TjFdlEyyxkzljYibS3wSin
	 ylzoxT/UqJRmfQerL5CO4Wvzg/XLKmAHYQCnyS9HkuUgpa1IssGENlORi8iE0VFESHJgg
	 v6aO+GEVfSafRZDms30BLauy5o7Ng98FNF4ShwJOJhgMZzqMjzl/qmsfB7xV7OWP7gQmF
	 8N3UCzSkIwAL6Yq70oheIgfYaiqQT3DbvLh6V/8iOzGfn4mXGMBmFANXd31KFDcrgtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRi5U4su;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B34C606A339;
	Fri, 11 Dec 2026 21:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRi5U4su
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B1C1F01562;
	Fri, 11 Dec 2026 21:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024407;
	bh=aYYWAOv4a12+GdaiftklqwznTmkibdPDLzdAoILWfaw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRi5U4suo1VbmCBATzGyMfjhvIssPtOB09U6ruVXWWeinOFC/jb/KHWbgk7ZTNTXd
	 04rzTfwL7frhxQU9aIZ9cwuhi18HzE2CoJ+VaXw/JNhFy7Vk0qVx4Xwqogp/jFiNek
	 WHR6KJsgRu3+ApYi75kxK1kdRTtyfDg+VK6CHMtUL9TST4AeXn6WdZdJEfVgGtDhoy
	 uJ4gJGKmgrHgegGkqeesXIQpnP58dgPgrcjiA3bKRr/r9L8yAE7OiX7VFTwjHEVpUT
	 9eWH9qdm5j13GJdP6I2SFIxr5WrZpyRGWjTDw5e5Z34/UIP+rEQkVbpgQiTrnkXWsR
	 4mGzFGiob0Txg==
Message-ID: <sashiko-outbox-264631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/14] net: ipa: add support for IPA v2.x memory map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-8-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-8-262afa3b27bc@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:26:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: ipa: missing cache maintenance for v2.x system window in
  ipa_mem_init()
- [Medium] net: ipa: missing paging-domain check in ipa_smem_init() and
  ipa_imem_init()
- [Medium] net: ipa: ipa_mem_init() masks iommu_map() error code as
  -ENOMEM
- [Medium] net: ipa: ipa_mem_init() maps hardcoded v2.x window without
  IOVA reservation
--

commit 05c243b008feed9e6615ad23cdfd064e9dde03a5
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x memory map

This commit adds IPA v2.x memory map handling, including 4-byte region
alignment, 32-bit DMA masks, the system header table, physical-address SMEM
fallback, and an IOMMU-mapped system table window.

> diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
> index 9a98dd6fee0c1..7db211a1c1346 100644
> --- a/drivers/net/ipa/ipa_mem.c
> +++ b/drivers/net/ipa/ipa_mem.c

[ ... ]

> @@ -584,8 +651,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t siz=
e)
> =20
>  	domain =3D iommu_get_domain_for_dev(dev);
>  	if (!domain) {
> -		dev_err(dev, "no IOMMU domain found for SMEM\n");
> -		return -EINVAL;
> +		/* IPA v2.x has no IOMMU: access SMEM by physical address */
> +		if (ipa->version > IPA_VERSION_2_6L) {
> +			dev_err(dev, "no IOMMU domain found for SMEM\n");
> +			return -EINVAL;
> +		}
> +		ipa->smem_iova =3D qcom_smem_virt_to_phys(virt);
> +		ipa->smem_size =3D size;
> +		return 0;
>  	}
> =20
>  	/* Align the address down and the size up to a page boundary */
> @@ -610,6 +683,9 @@ static void ipa_smem_exit(struct ipa *ipa)
>  	struct device *dev =3D ipa->dev;
>  	struct iommu_domain *domain;
> =20
> +	if (!ipa->smem_size)
> +		return;	/* SMEM memory not used */
> +
>  	domain =3D iommu_get_domain_for_dev(dev);
>  	if (domain) {
>  		size_t size;
> @@ -618,15 +694,41 @@ static void ipa_smem_exit(struct ipa *ipa)
>  		if (size !=3D ipa->smem_size)
>  			dev_warn(dev, "unmapped %zu SMEM bytes, expected %zu\n",
>  				 size, ipa->smem_size);
> -
> -	} else {
> -		dev_err(dev, "couldn't get IPA IOMMU domain for SMEM\n");
>  	}

[Severity: Medium]
Should ipa_smem_init() and ipa_smem_exit() check domain->type &
__IOMMU_DOMAIN_PAGING like ipa_mem_init() does?

When the device is attached to an IOMMU_DOMAIN_IDENTITY domain (for example
with iommu.passthrough=3D1), iommu_get_domain_for_dev() returns a non-NULL
domain without __IOMMU_DOMAIN_PAGING.  Calling iommu_map() in
ipa_smem_init() then hits WARN_ON_ONCE in iommu_map_nosync() and returns
-EINVAL, failing probe, and ipa_smem_exit() would similarly warn in
__iommu_unmap().

ipa_imem_init() and ipa_imem_exit() have the same missing paging-domain
check, and ipa_imem_init() also lacks a !domain physical-address fallback if
an IPA v2.x DT without an IOMMU supplies an sram node.

[ ... ]

> +	 * Note that the device tree should reserve this range in the
> +	 * domain's IOVA allocator (a reserved-memory node with an
> +	 * iommu-addresses property referencing this device, as the
> +	 * sdm630 DTS provides); without that reservation a later
> +	 * DMA-API mapping could be handed an overlapping IOVA.  The
> +	 * zeroed pages also rely on the IPA's DMA path being coherent,
> +	 * since no explicit cache maintenance can be done without a
> +	 * DMA-API mapping.
> +	 */
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		struct iommu_domain *domain =3D iommu_get_domain_for_dev(dev);
> +		size_t size =3D SZ_1M;
> +		size_t npages =3D size >> PAGE_SHIFT;
> +		struct page **pages;
> +		size_t n;
> +
> +		/* An identity domain leaves DMA untranslated, so there is
> +		 * nothing to map; a blocking domain cannot do DMA at all.
> +		 * Only a paging domain needs the window.
> +		 */
> +		if (domain && (domain->type & __IOMMU_DOMAIN_PAGING)) {
> +			pages =3D kmalloc_array(npages, sizeof(*pages),
> +					      GFP_KERNEL);
> +			if (!pages)
> +				return -ENOMEM;
> +
> +			for (n =3D 0; n < npages; n++) {
> +				struct page *page;
> +
> +				page =3D alloc_pages(GFP_KERNEL | __GFP_ZERO,
> +						   0);
> +				if (!page)
> +					break;
> +
> +				if (iommu_map(domain,
> +					      IPA_V2_SYSTEM_WINDOW +
> +					      (n << PAGE_SHIFT),
> +					      page_to_phys(page), PAGE_SIZE,
> +					      IOMMU_READ | IOMMU_WRITE,
> +					      GFP_KERNEL)) {
> +					__free_pages(page, 0);
> +					break;
> +				}
> +
> +				pages[n] =3D page;
> +			}

[Severity: High]
Is the IPA v2.x system window missing cache maintenance and IOMMU_CACHE
handling?

alloc_pages(GFP_KERNEL | __GFP_ZERO, 0) zeroes each page through the CPU's
write-back cacheable mapping, leaving dirty zero lines in CPU caches while
DRAM still holds prior contents.  Mapping the pages with only IOMMU_READ |
IOMMU_WRITE omits IOMMU_CACHE, which in arm_lpae_prot_to_pte() leaves the
SMMU PTE Normal Non-Cacheable and Outer Shareable, so SMMU-translated
accesses bypass CPU caches even on a coherent interconnect (and the sdm630
IPA node does not set dma-coherent).

As a result, IPA hardware walking the window can read stale DRAM contents
from previously freed pages, and later eviction of dirty CPU zero lines can
overwrite data written by hardware or firmware.  Compare
__iommu_dma_alloc_noncontiguous(), which sets IOMMU_CACHE for coherent
devices and calls arch_dma_prep_coherent() when !(ioprot & IOMMU_CACHE).

> +
> +			if (n < npages) {
> +				/* Undo the partial window */
> +				size_t m;
> +
> +				for (m =3D 0; m < n; m++) {
> +					iommu_unmap(domain,
> +						    IPA_V2_SYSTEM_WINDOW +
> +						    (m << PAGE_SHIFT),
> +						    PAGE_SIZE);
> +					__free_pages(pages[m], 0);
> +				}
> +
> +				kfree(pages);
> +				return -ENOMEM;
> +			}

[Severity: Medium]
Does this unwind path mask the error returned by iommu_map() as -ENOMEM?

If iommu_map() fails with an error such as -EEXIST or -EINVAL, capturing its
return value in ret and returning ret here would preserve the actual failure
reason instead of reporting -ENOMEM.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
> index b25babade787e..f032e0a1557df 100644
> --- a/drivers/net/ipa/ipa_mem.h
> +++ b/drivers/net/ipa/ipa_mem.h
> @@ -45,6 +45,12 @@ struct ipa_mem_data;
>  /* The maximum allowed size for any memory region */
>  #define IPA_MEM_MAX	(2 * PAGE_SIZE)
> =20
> +/* Size of the IPA v2.x system (DRAM) header table */
> +#define IPA_SYSTEM_HDR_SIZE	2048
> +
> +/* Base of the firmware-reserved IPA v2.x system table window in DRAM */
> +#define IPA_V2_SYSTEM_WINDOW	0xfd900000

[Severity: Medium]
Can mapping the hardcoded IPA_V2_SYSTEM_WINDOW directly into a DMA-API
paging domain collide with runtime IOVA allocations?

0xfd900000 sits only 38 MiB below the 32-bit top-down IOVA limit, and
relying on a DT reserved-memory iommu-addresses node does not protect all
IPA v2.x platforms.  qcom_iommu_ops (used by msm8953 and msm8976) does not
implement .get_resv_regions and ignores DT reservations, and in a shared
IOMMU group iommu_dma_init_domain() only reserves regions for the first
device initialized.

When the DMA allocator hands out an overlapping IOVA, arm_lpae_init_pte()
warns and fails with -EEXIST on 4 KiB mappings or unmaps the existing L3
page table backing the system window on 2 MiB block mappings.  Conversely,
if a DT reserved-memory node provides both reg and iommu-addresses,
of_iommu_get_resv_regions() pre-maps it as IOMMU_RESV_DIRECT and
ipa_mem_init()'s unconditional iommu_map() fails probe with -EEXIST.

Deriving and verifying the reserved region via DT or reserving the IOVA
range in the driver would avoid these collisions and avoid hardcoding a
single SoC address for all IPA v2.x versions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D8
