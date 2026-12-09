Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852702;
	b=jE8OmNsozcXKhOpqD2R3YQc22+fkaguh1YaAR5urIeOfqGxdaNB/ENC6xhcmg9VKvA4T
	 kCxxBirHBNG5IydWswveG4wnoZIShYKmMA9N+R9iQganXI+yz434+RWHxgpYb6jfr75tO
	 rM77/YEHIf5ZU9g6n0R8FOHgJB9uOng5XoRYEhyountdDmVMF/zSSkYpjXyyn7dkd/EW2
	 PpQVSKljVRJGrHFOSuMCozwAZS6DUVtgUQ1gGg9AI/C0oiu+5/xGZW/G6Uq38pNBMHhik
	 rLBMXur5VF1areTieu6O66lp/z1XnfDHZNJpv/6xXj4LIt0+pYqqsqObhZFpBihAbVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2wpwxcTHAnihXueCM4b2B92NvC93VNjabl64UObQKlo=;
	b=QwSQs1UsCBhNaOJ+QBqFPFc40Q+UD6yTYesUlsyTZYYhf5GpibmHbIe4cemX79cT0cYF
	 X6CI07psmCQZVHqp3gCqg58pJ5b+2XKGIuYYqdrFdTH9pZlV2QrLzDzfjtU2SVWHVF2u1
	 uRdOM6dv7EG5Bc6M+43x4GErH19QmCaODWHNRHbVTFlfaK8S6OKl+w/fThoJHZFlNYu2/
	 kYMDGP6H2X9jSy5GssPgnezLznGvn8qNDKXkpSXVPDy1SxFe0WxbMe2t2iWI4v9lN8zq5
	 ssza7BctxYlGerCIZt6MEVkggG55oCEINagnMnDCADKU89BIQnJ4oQ4WIoy3BSkdjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hBIuBIIW;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4D2606A31A;
	Wed,  9 Dec 2026 21:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hBIuBIIW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796852701; x=1828388701;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2wpwxcTHAnihXueCM4b2B92NvC93VNjabl64UObQKlo=;
  b=hBIuBIIWdhv5S3NZj/ZHIwmBTMsGfuUH/hbL2ntm6/Jy39zN2g/6/xYJ
   7pgHwyQTIz/M/Jpa9FzYWo6e5tFOByGJiI0KgccUF906i7dNqB3i+tAl4
   bC5wcyJswS0iu9Tzaaf0w45v0yiHwJFABY1K9aTlvh83bP9RHVXx1297g
   YDNyZCZjQLaddaFAx1DZZtupEHvS4jK7uCvP15uk9Elc/LBmh/JBNGoZM
   WKqz6R8jWEKLPZDQteV4m1Pb2pJ03tDMZO8PhGm+rhPMKdun3RIdSI6l4
   iXC3gvsB0EKmBrEyw3SiNn6lNZw5NPIIYZZSbBzS1qVa5Y/WUeXH5Maap
   g==;
X-CSE-ConnectionGUID: Km+7f9aQT9OpUCgYOqwjiA==
X-CSE-MsgGUID: nN2WEawHQK+CEo6Dq2HyRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5852359"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5852359"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:45:00 -0800
X-CSE-ConnectionGUID: OigPEBuTSvq/nl6zvj5sXQ==
X-CSE-MsgGUID: kuTXujpKQMi6NJgHmKlkPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15179102"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa008.jf.intel.com with ESMTP; 09 Dec 2026 13:45:00 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Karim Manaouil <kmanaouil.dev@gmail.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Wed,  9 Dec 2026 13:38:55 -0800
Message-ID: <20261209213855.246931-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com> <20261201141259.2124188-5-daniel1.byrne@intel.com> <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

(cc trimmed.)

On Sun, 6 Dec 2026 22:29:01 +0000, Karim Manaouil wrote:
> Do you have some numbers with these patches? Preferably with a
> breakdown.

Hi Karim,

Thanks for taking a look at this and for sharing your patch.

I ran some tests for this. The test is move_pages() with one thread
between two NUMA nodes with DSA, with both 4 KiB folios and 2 MiB
folios. With copy on the CPU as the baseline I get:

                                    4 KiB    2 MiB
  dcbm (in this RFC)                1.0x     7.1x

So for 4 KiB folios the RFC only matches the CPU right now. For a
breakdown, I added some timers to see where the time is spent for a
4 KiB folio. The copy time is about the same as the CPU copy would
take, and it is split like this:

  DMA mapping                         6%
  prep and submit                    34%
  asleep, waiting for completions    39%
  waiting for the last completions    3%
  unmapping and cleanup              18%

On top of that there is a bit more than one interrupt for every two
folios, and the interrupt threads use about half of that time again on
another core.

> 1) There are several allocations here which adds up to the latency.
> The sgtables and the descriptors, including dmaengine_prep_dma_memcpy()
> which allocates the struct dma_async_tx_descriptors and the submit which
> allocates the IDXD hardware descriptors.

I didn't see the allocations show up in the timers. Patch 10 removes
the sg tables of patch 4 and maps the folios one by one, and idxd takes
its descriptors from a pool that is set up when the work queue is
enabled. But every folio still gets a descriptor of its own, and the
prep and submit for each one is about a third of the time.

> 2) Completion is really inefficient as there are potentially several
> context switches involved.

Yes, I think this is the largest part. The thread goes to sleep about
once every 30 folios to wait for room on the channel, and every
descriptor asks for an interrupt.

> I have attached my patch to this email. Please check the code and let
> me know what you think of this direction. Also Shivank could comment on that.

I tried your patch in the same test. It didn't build for me on
v7.4-rc2 as it is. I think it needs some other changes of yours (the
descriptor arrays with their DMA addresses, idxd_prep_batch_desc() and
linux/latency.h), and it is written for an earlier version of Shivank's
interface. So I (using an LLM) ported the path that runs today, which
is one descriptor per folio written straight to a dedicated work queue
and then polled, since the batch path is behind the BUG_ON(). In the
port the folios always go through dma_map_page(), the destinations get
the copied marker that v6 asks for, and the BUG()s are error returns. I
can send you the port if you would like to check that I didn't change
anything that matters.

For your patch I got the numbers:

                                    4 KiB    2 MiB
  your patch (ported)               1.8x     9.3x
  your patch + IOMMU in pt mode     2.4x    10.1x

The copy of a 4 KiB folio takes a bit more than a third of the time it
takes in the RFC, and more than half of what is left is the DMA mapping
and unmapping, which is why passthrough mode helps so much.

Most of the difference probably comes from the RFC having one
descriptor and one interrupt per folio, and not so much from going
through dmaengine. Patch 8 brings back DMA_MEMCPY_SG so that a provider
can take many folios as one transaction. The idxd side of that is what
I mentioned to Frank on patch 8. It sends such a transaction as one DSA
batch descriptor, and it isn't posted yet because it depends on some
idxd fixes that have not quite yet been posted. With the fixes and batch
support, my same test gives:

                                    4 KiB    2 MiB
  dcbm w/idxd batch support         1.8x     7.5x
  same + IOMMU in pt mode           2.4x     9.0x

So for small folios the two end up at about the same rate, with one
interrupt for every 32 folios. On four channels the 2 MiB numbers
increase to 8.4x and 12.5x.

Where your patch is still ahead is the 2 MiB folios on a single queue,
and I think that is the polling. The cost is that the CPU is busy for
the whole copy, where the thread in the RFC is asleep for about 80% of
it. I have a series that lets a dmaengine client poll for a descriptor
[1], so the client could spin for a short time before it sleeps. I
think that could be a good middle ground here. I think it's best to
stay with dmaengine to keep it generic.

Thanks,
Daniel

[1] https://lore.kernel.org/dmaengine/20261019150632.4026424-1-daniel1.byrne@intel.com/
