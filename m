Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734026;
	b=GgMP+r7akpBd0sNluzs1Y9LS8T0Ob/iTkpydJPyzoAIyK7DRpe4LoL+k0q7Dx5XVJsIk
	 ocnXapRYCmJRQJAUDiaomC40QtM2njyAdBPRromk1h13cKC4U8LQTiOol2+8iCZ31tFa9
	 3GQvsC8TqrLRdnD41neJGxvObU8gOADpV6fdZ6bNckY5G8x0PzJul1OO8MsCVbsyeqSNu
	 q1yHsKAvlr7/ifPcsEOybX5MkA0nyvzNQsjYNhGRSmPCIjqGh48NkgJz010fBr3o+bFCn
	 0LOVjHq5fF8N56KKe614YqDZ8q2cSy5hDrN8ahGwRXQUgQ5CJnDJH1wWINFNZdUU4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UlYKoPTqMY3Huk7WIENY7IZPLGzJ6LIMHGIYsndh0/A=;
	b=FH6VNmMv9yNteSxyKWogsoliRwElWJDtjQBnR0mGf4neioLpLROYkchbbPIyl9k/Cju9
	 DRXulHxe+yHGd9hqLwwYBa9+Yb6hks+iSaR8zbeSTCGX2y55xsjrelNaLle2GsbYqrro9
	 YOax2aG/0GnR0UJ6MehKUJKtqJvXrviZUyAEtk3rLc/zIpbz48P7el7Km5wZIPBZvZ2mZ
	 TXF3EqD7SILtM+HVmEO/m259mWqUtdJhUQAlVk3M3Xx5SlgJYNIuar7h+cCAZnPz9LIzD
	 hNXqcsTydgaz6dwjEnKBbP5xFcxvTn9pMs3tL/AijYa0ElMUd/luNrTpi3iQEsRfDzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT7MHARj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABD5606A687;
	Tue,  8 Dec 2026 12:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT7MHARj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02731F00A10;
	Tue,  8 Dec 2026 12:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734026;
	bh=UlYKoPTqMY3Huk7WIENY7IZPLGzJ6LIMHGIYsndh0/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AT7MHARjWJ6Fly9HmSbOizd2w4UP1XFM34Sk36EguJz+ohaYG+ciciR1whr9W1YNg
	 mjsSnh/FhJ9ly56WVjHD7hSNXNZ7jDLldHa338tf8lG1tr/SgKoir+eEEGdnOGKfVl
	 cHwLFe/h7HxmSupQ6SCu16tmcy4Z47twmQo/Gtt8PE/7eZNHZdIukpzZU+6yle10Wy
	 CWpCAQOvXNMaHEhXppR9AEYPMmO/UGGVmt3WraY0B7al47XjACDurPfB9Mzs0RNSLA
	 9mnhmzBg0XewOZThd81dPmI3/ZPEFU5KwO+xIkmIkreTheP7jxo4X0XG9CbBlGMX5b
	 wSQygbcJeSYtA==
Message-ID: <sashiko-outbox-256510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/16] net: ipa: add support for IPA v2.x memory map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-9-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-9-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:05 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] net: ipa: missing cache maintenance for IPA_V2_SYSTEM_WINDOW
  mapping
- [High] net: ipa: unsafe unreserved IOVA mapping for
  IPA_V2_SYSTEM_WINDOW
- [Medium] net: ipa: costly order-8 DMA32 allocation in ipa_mem_init()
- [Medium] net: ipa: leak of system_window_page and IOMMU map on
  ipa_mem_init() error
- [Medium] net: ipa: leak of system_hdr_virt on err_dma_free path in
  ipa_mem_config()
- [Low] net: ipa: empty commit message body omits rationale for v2.x
  memory map
- [Low] net: ipa: asymmetric teardown in ipa_smem_exit() on IOMMU-less
  IPA v2.x
- [Low] net: ipa: relaxed modem offset alignment on v3.0+ in
  ipa_mem_valid_one()
- [Low] net: ipa: new IPA_MEM_V4/V6_FILTER_AP IDs rejected by
  ipa_mem_id_valid()
--

commit dd4043a17fdccfa02283c425697629eaaae628be
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add support for IPA v2.x memory map
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
The commit message body is empty.  This patch introduces several
hardware-specific changes for IPA v2.x, including the hardcoded 1 MiB IOMMU
mapping at IPA_V2_SYSTEM_WINDOW (0xfd900000), the 2048-byte coherent system
header table, byte-unit decoding of SHARED_MEM_SIZE, 4-byte region alignmen=
t,
32-bit DMA mask selection, IOMMU-less SMEM handling, and v2.x region
differences (omitting hashed tables and non-v2.5 PROC_CTX regions, adding
IPA_MEM_ZIP and IPA_MEM_V4/V6_FILTER_AP).  A changelog explaining the
hardware requirements behind these changes would help reviewers evaluate
them.

> diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
> index 887e7d5a94b4c..c36e2da29940b 100644
> --- a/drivers/net/ipa/ipa_mem.c
> +++ b/drivers/net/ipa/ipa_mem.c

[ ... ]

> @@ -235,13 +257,17 @@ static bool ipa_mem_valid_one(struct ipa *ipa, cons=
t struct ipa_mem *mem)
>  		return false;
>  	}
> =20
> -	/* Other than modem memory, sizes must be a multiple of 8 */
> -	size_multiple =3D mem_id =3D=3D IPA_MEM_MODEM ? 4 : 8;
> +	/* Other than modem memory, sizes must be a multiple of 8 (or 4 on
> +	 * IPA v2.x, whose table entries are 32 bits wide).
> +	 */
> +	size_multiple =3D mem_id =3D=3D IPA_MEM_MODEM ||
> +			ipa->version <=3D IPA_VERSION_2_6L ? 4 : 8;
>  	if (mem->size % size_multiple)
>  		dev_err(dev, "region %u size not a multiple of %u bytes\n",
>  			mem_id, size_multiple);
> -	else if (mem->offset % 8)
> -		dev_err(dev, "region %u offset not 8-byte aligned\n", mem_id);
> +	else if (mem->offset % size_multiple)
> +		dev_err(dev, "region %u offset not %u-byte aligned\n",
> +			mem_id, size_multiple);

[Severity: Low]
Does reusing size_multiple for mem->offset unintentionally relax
IPA_MEM_MODEM offset alignment on IPA v3.0+ from 8 bytes to 4 bytes?

Previously mem->offset was checked against 8 bytes unconditionally, while
only IPA_MEM_MODEM size allowed a 4-byte multiple.  Using a separate offset
alignment (4 on IPA v2.x, 8 on v3.0+) would preserve the 8-byte offset check
on v3.0+.

[ ... ]

> @@ -357,10 +387,32 @@ int ipa_mem_config(struct ipa *ipa)
>  	virt =3D dma_alloc_coherent(dev, IPA_MEM_MAX, &addr, GFP_KERNEL);
>  	if (!virt)
>  		return -ENOMEM;
> +
>  	ipa->zero_addr =3D addr;
>  	ipa->zero_virt =3D virt;
>  	ipa->zero_size =3D IPA_MEM_MAX;
> =20
> +	/* IPA v2.x also keeps a header table in system (DRAM) memory; the
> +	 * IPA needs to know where it is.  Allocate it now so the address is
> +	 * stable before it is programmed during setup.
> +	 */
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		size_t size =3D IPA_SYSTEM_HDR_SIZE;
> +
> +		virt =3D dma_alloc_coherent(dev, size, &addr, GFP_KERNEL);
> +		if (!virt) {
> +			dma_free_coherent(dev, ipa->zero_size, ipa->zero_virt,
> +					  ipa->zero_addr);
> +			ipa->zero_size =3D 0;
> +			return -ENOMEM;
> +		}
> +
> +		memset(virt, 0, size);
> +		ipa->system_hdr_addr =3D addr;
> +		ipa->system_hdr_virt =3D virt;
> +		ipa->system_hdr_size =3D size;
> +	}

[Severity: Medium]
Does the err_dma_free path in ipa_mem_config() leak ipa->system_hdr_virt?

If IPA_MEM_UC_EVENT_RING fails the 1024-byte alignment check later in
ipa_mem_config(), err_dma_free only frees ipa->zero_virt, and ipa_config()
does not call ipa_mem_deconfig() when ipa_mem_config() returns an error.
Calling ipa_mem_deconfig(ipa) at err_dma_free would free both buffers and
clear their fields.

[ ... ]

> @@ -571,8 +631,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t siz=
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

[Severity: Low]
Should ipa_smem_exit() also handle a NULL IOMMU domain on IPA v2.x?

When ipa_smem_init() succeeds without an IOMMU domain, ipa_smem_exit() still
logs dev_err(dev, "couldn't get IPA IOMMU domain for SMEM\n") on teardown,
and unlike ipa_imem_exit() it does not return early when !ipa->smem_size.
Also, ipa->smem_iova is not read anywhere outside ipa_smem_exit().

[ ... ]

> @@ -637,12 +703,43 @@ int ipa_mem_init(struct ipa *ipa, struct platform_d=
evice *pdev,
>  	if (!ipa_table_mem_valid(ipa, true))
>  		return -EINVAL;
> =20
> -	ret =3D dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
> +	ret =3D dma_set_mask_and_coherent(dev, IPA_IS_64BIT(ipa->version) ?
> +					 DMA_BIT_MASK(64) : DMA_BIT_MASK(32));
>  	if (ret) {
>  		dev_err(dev, "error %d setting DMA mask\n", ret);
>  		return ret;
>  	}
> =20
> +	/* IPA v2.x keeps its system route/filter/header tables in DRAM at
> +	 * a fixed, firmware-reserved address range.  The hardware walks
> +	 * them during setup and at run time, so the range must be mapped
> +	 * even though the driver does not own its contents.  Map a zeroed
> +	 * window covering it.
> +	 */
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		struct iommu_domain *domain =3D iommu_get_domain_for_dev(dev);
> +		struct page *page;
> +
> +		if (domain) {
> +			size_t size =3D SZ_1M;
> +			phys_addr_t phys;
> +
> +			page =3D alloc_pages(GFP_KERNEL | __GFP_ZERO |
> +					   __GFP_DMA32, get_order(size));
> +			if (!page)
> +				return -ENOMEM;

[Severity: Medium]
Does alloc_pages() need a 1 MiB physically contiguous ZONE_DMA32 allocation
here?

On 4 KiB pages, get_order(SZ_1M) is order 8, well above
PAGE_ALLOC_COSTLY_ORDER, which can stall in direct compaction or fail with
-ENOMEM on fragmented systems.  Because this path only runs behind an IOMMU
domain, neither physical contiguity nor __GFP_DMA32 is needed; mapping
non-contiguous order-0 pages would avoid high-order allocation failures.

> +
> +			phys =3D page_to_phys(page);
> +			if (iommu_map(domain, IPA_V2_SYSTEM_WINDOW, phys, size,
> +				      IOMMU_READ | IOMMU_WRITE, GFP_KERNEL)) {
> +				__free_pages(page, get_order(size));
> +				return -ENOMEM;
> +			}

[Severity: High]
Are CPU caches missing maintenance before IPA hardware accesses the
IPA_V2_SYSTEM_WINDOW pages?

alloc_pages(..., __GFP_ZERO) zeroes the 1 MiB buffer through the CPU's
cacheable linear mapping, and iommu_map() maps it without IOMMU_CACHE or any
cache clean/invalidate.  On non-coherent IPA v2.x platforms behind an SMMU
(such as SDM630), the hardware can read stale pre-allocation DRAM instead of
zeroes and later dirty cache evictions can overwrite hardware writes into
the window.

[Severity: High]
Can mapping the unreserved IOVA IPA_V2_SYSTEM_WINDOW directly into the
device's DMA IOMMU domain collide with DMA-API allocations?

With a 32-bit DMA mask, iommu_dma_alloc_iova() allocates IOVAs top-down from
0xffffffff without knowing that [0xfd900000, 0xfda00000) is in use, so norm=
al
DMA mappings can overlap it and fail with -EEXIST or unmap the window.  Als=
o,
if the device is on an IOMMU_DOMAIN_IDENTITY domain (such as with
iommu.passthrough=3D1), iommu_map() hits WARN_ON_ONCE and returns -EINVAL,
which this check masks as -ENOMEM.  Finally, hardcoding IPA_V2_SYSTEM_WINDOW
to 0xfd900000 for all IPA v2.x versions is SoC-specific rather than coming
from reserved-memory or per-SoC data.

> +
> +			ipa->system_window_page =3D page;
> +		}
> +	}
> +
>  	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "ipa-shared"=
);
>  	if (!res) {
>  		dev_err(dev,

[Severity: Medium]
Does ipa_mem_init() leak ipa->system_window_page and its IOMMU mapping on
later error paths?

If platform_get_resource_byname(), memremap(), of_address_to_resource(),
ipa_imem_init(), or ipa_smem_init() fails (for example, -EPROBE_DEFER from
SMEM), ipa_mem_init() returns without unmapping IPA_V2_SYSTEM_WINDOW or
freeing ipa->system_window_page, and ipa_probe() does not call
ipa_mem_exit() on error.  The stale IOMMU mapping at IPA_V2_SYSTEM_WINDOW
also causes any subsequent probe retry to fail in iommu_map().

> diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
> index b25babade787e..b2e78d8b6ab03 100644
> --- a/drivers/net/ipa/ipa_mem.h
> +++ b/drivers/net/ipa/ipa_mem.h
> @@ -45,14 +45,22 @@ struct ipa_mem_data;

[ ... ]

>  	IPA_MEM_V4_FILTER_HASHED,	/* 2 canaries */
>  	IPA_MEM_V4_FILTER,		/* 2 canaries */
> +	IPA_MEM_V4_FILTER_AP,		/* 2 canaries (IPA v2.0) */
>  	IPA_MEM_V6_FILTER_HASHED,	/* 2 canaries */
>  	IPA_MEM_V6_FILTER,		/* 2 canaries */
> +	IPA_MEM_V6_FILTER_AP,		/* 0 canaries (IPA v2.0) */

[Severity: Low]
Should IPA_MEM_V4_FILTER_AP and IPA_MEM_V6_FILTER_AP be handled in
ipa_mem_id_valid() or dropped?

Neither ID has a case in ipa_mem_id_valid(), so any configuration using them
is rejected with -EINVAL in ipa_mem_valid_one().  They are also unused in
this series and appear to overlap with the existing IPA_MEM_AP_V4_FILTER and
IPA_MEM_AP_V6_FILTER IDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D9
