Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905983;
	b=WgNwRYElfVxsiHnvLFuO0ioou0gw7nNRuKLV9EyYRBhsEN0Ns2sNP+7iHNrbs3mRH3/f
	 KP/Pyz66ueiukKzziXR6+Zn7M9eykcGyE1YKsv93syJQb0L45wo1LsNYEEQCoTIUngm7S
	 H6WC9X3f4NnJrODL0sUvh4xd5XPTd4Tbw8r3tH1H3e6508YEyPnj5IiYPF1NW0RoPFsJh
	 NnEkqFpmysbV/ziDkfoZCF92kHfL4wDu8HNOChGiEBPoyD85pMZ3HTnqNAUQiTrOXE10B
	 kPkEUuKqPDcvGWHGLhaKtT72WRe5iNMJLuY0ra5fd9vW+FdOIvKWHG/PIk64jPH4ZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=nrezj/Vw82k8vChB0nni3Yulby60MtCtHuFn95tP6TA=;
	b=S/E6sGswyBXpJd1OryIL2YEXNncyWn/5DKUXq+YjUyWO5qXlSVPtVKrHp75iUpHjMQ4p
	 WAMjQDr6KYF9ARsjvh1Ib7VdKA3IuK/aqG+W+cLThNmkA/lWqw0zWV9RbF6Ew8nFd41sk
	 NICZQ2pTW76awHh/FkNYfwis5tkrdA+Kux+/GmbPGMTMj3IElggNTqH8Y9UBFNa51STkt
	 ZtlwlZ+zSZWZl0HpzIBE1aNgwUSCmDV58ZsRJGWhUCWcAdQcO1GR9tx0E/QaJIVMDg+Ta
	 qeTkhULfiBo9bpfkQTHAPDztFteNrOcGX8H8pwToqFNft11tWpqCUvD1gXwWD3diPQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0U7cuty;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3047606A321
	for <dmaengine@vger.kernel.org>; Sat, 28 Nov 2026 22:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3047606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0U7cuty
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b595602a4dso2089147b3.1
        for <dmaengine@vger.kernel.org>; Sat, 28 Nov 2026 14:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795905982; x=1796510782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nrezj/Vw82k8vChB0nni3Yulby60MtCtHuFn95tP6TA=;
        b=w0U7cutyxhL+HvV5jJzdIqF6mNEIcchTfHeqV1M7t68+yO5s0Bgt4PXo/fAcMHumot
         kSX9qK5gsW3ioRU0A3VL0XjLMlsOdfSgT6vPrtKJU5ZQYOy/g21l3jr/vnwNhBl20i+0
         N6qthifWe3UeQyOYUhctrmVpFK9MeXp3jcbjPw7ilqK0octS/1saQKO+GxcCcDwcZ1rJ
         gg4m3bjPaSdufKFBIq6KHXTt/Lcx8yE8FoJWkQOdr+ZeQbHDhXP3DB8Iw02GECFq8jCH
         XRViVwIzcOILPlBXTCMOrNYjzlBbrWpPDzVFRCiY53TXRnwBNcCEPiJso2rwpAS1h7Z5
         8/mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795905982; x=1796510782;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrezj/Vw82k8vChB0nni3Yulby60MtCtHuFn95tP6TA=;
        b=pSVOipkmSLbb/EKMl6H61KsnwfZLlDicGSg1tlUg9KMu9F9FTy3wUl7D2UbVKncvOs
         hcAStj/lfcRHuyko5RvAd6T0yR0/5kOeKNKhPq8iVKqg2lBa6yK6coLG0s1yt8ScotJr
         30UKGjfVaY+kOSbLBkwLF8MQkWo9M4loOkA1WChK7nq+40cxCLzYicUZoshvIJxkg3L4
         yGNDtFGUcjh10H8+RwPp4MjXN4YM1FXebULRt2cTtvqavZqGQPkk7tEQI3ozeZSlMje0
         CEbjlxVFGrOszyLMgbTgfqyVytNZp/M65fUZzHgwv9fPfNV9taXAp1WhNEY1mgY9IpW1
         7Ksw==
X-Forwarded-Encrypted: i=1; AL+hErFUIa3WB8Rsd16t36h7qKi4amJpTDXZELuFirV87e2JpZ/1d13hWi9S8OP0mq9SXLgAQpK+uRoNCo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z96Zj13Jf7z/o9euubUGWpw55tGuW+iD/S18cEEYQeSU865nU1T
	Vq84pNlmMyVItuoQkHzKM4qYUbfJA/sDB4b3Ia/Bo1tmYZyDyJrmG+E=
X-Gm-Gg: AZFdTZe7/F32vmyLOquGtS56Y4zFyDtFToe3Ip6R6Q3BrfRGIpYglzsvsatoHX69VbO
	obPindn+en0nRpvdOqXEb2UheYZeP/YZiz9KT4bMpAQVrNYZdaZq4ZfMKWLIk31OwW8PQxwv9R0
	PTNDwukEb10NDHDOLjHZsWCrbOlHZc6j/3Y0kIGwgmD/nksxh7PqRyOv2FcnT2RNarGW3m/Gbsa
	5dopf5teNCiTQKkroia83s5wHQsB4KHf2/eQI/Gdc1aqfLWe9NO8S+6y86cZj9nmkhVS3qqj06E
	OKOjCbZ6AY8wAzRbZqCyHG+9BDc89Iue9Q69B99eCZ1YH1P7SdIQCkgFQkZpBKfZaHQ164XbwNT
	b/ikOozXK52ZSmayvC1SFkUsQKyQBjH4yk3McodISZIKZWJapaErVhkr8H+ouplDYSZz6Vgrjd0
	pz4olbWSNsPz8Lc9dnD1s7XLXQyDjukt1Omi+0A2b988TDOAjPn36vpOYU/B0GEEWiSmg2AQ0tI
	KHqqmi9essZxXasWSZtTaErtOd/KGSkggoo0vKzHMuHao3bdQFjmz3vTolRQUKNaH1tVQXney5Z
	6OFZ4M445hCHZ4usPrAspUnxr2Rj36lRmc0P+lHTJ/G4FHsm15Hws7B+2AMJe5ZBjm7I9jVrYpD
	Zrn0eBKpWajsD+A==
X-Received: by 2002:a05:690c:9b0f:b0:8b4:dccd:6ddb with SMTP id 00721157ae682-8b52047d59bmr93867187b3.50.1795905981550;
        Sat, 28 Nov 2026 14:46:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:930:7703:322a:a2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520ca0cf8sm107688427b3.29.2026.11.28.14.46.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 14:46:21 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Shivank Garg <shivankg@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH RFC v6 0/5] Accelerate page migration with batch copying and hardware offload
Date: Sat, 28 Nov 2026 14:46:16 -0800
Message-ID: <20261128224616.66122-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com>
References: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com>
Content-Type: text/plain; charset="us-ascii"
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

On Tue, 30 Jun 2026 07:28:36 +0000, Shivank Garg wrote:
> By batching the copy phase, we create an opportunity for hardware
> acceleration. This series builds the framework and provides a DMA
> offload driver (dcbm) as a reference implementation, targeting bulk
> migration workloads where offloading the copy improves throughput
> and latency while freeing CPU cycles.

Hi Shivank,

Following our DAMON perf-event access-sampling RFC v4 [1] for tiered
DRAM and CXL memory, I evaluated v6 on the demotion and promotion path.
Below are the test setup, findings on channel lifetime, completion
ordering, and fault recovery, and a proposal for follow-up work.

How I tested
------------
Setup:
- Kernel: v6 on mm-new.
- Systems and memory: an AMD EPYC system (for SDXI) and an Intel Xeon
  system (for DSA), each with DRAM and a CXL Type 3 memory expander.
- Providers:
  * AMD SDXI: Nathan's v4 driver [7], 16 channels.
  * Intel DSA: the idxd driver, 4 devices, with Vinicius's idxd fixes
    v2 [3]. Its 7/8 (6/6 in v1 [2]) keeps a DSA channel usable after
    dmaengine_terminate_*(), which held channels rely on.

Configurations compared:
- CPU copy: baseline migration with DMA offload disabled.
- v6 as posted: dcbm as submitted in this series.
- v6 with dcbm changes, called "held channels" below:
  * Hold DMA channels while offloading is enabled (instead of
    requesting and releasing channels on every batch), and release
    held channels when a provider unbinds.
  * Wait for every descriptor on out-of-order DMA engines (instead of
    putting a completion callback only on the last descriptor).
  * Recover from faulted channels in three steps:
    - Replace a faulted channel after its timeout.
    - Drain all failed channels in parallel. v6 terminates them one
      by one.
    - Fall back to CPU copy when failed channels cannot be replaced.
    Section 3 compares held channels with and without these steps.

Workloads and metrics:
- move_pages() throughput (GB/s over the whole syscall):
  * 1 GiB of 2 MiB THPs, DRAM -> CXL.
  * Each migrate_pages() call moves one THP.
  * GB/s = bytes migrated / wall time of the move_pages() call.
  * This covers all the syscall does: page lookup and isolation, then
    unmap, copy and remap inside migrate_pages().
- DAMON migrate_cold and migrate_hot throughput (GB/s inside
  migrate_pages() only):
  * 4 GiB of 2 MiB folios. Cold moves DRAM -> CXL, hot CXL -> DRAM.
  * GB/s = bytes migrated / time inside migrate_pages().
  * The time comes from the tracepoints mm_migrate_pages_start and
    mm_migrate_pages.
  * kdamond also monitors between its migrations, so its wall time is
    not a migration rate.
- The two GB/s are not comparable with each other. Each is compared
  only across the configurations below.
- NUMA hint-fault promotion latency (us):
  * NUMA balancing in memory-tiering mode (numa_balancing=2).
  * The task is pinned to the CPUs of the DRAM node.
  * Its memory is first placed on the CPU-less CXL node.
  * Each hint fault promotes one 2 MiB THP or 4 KiB page, inside the
    fault. Every traced fault promoted one folio.
  * Latency = median ftrace function-graph duration of
    handle_mm_fault() for the task.
- Reliability tests:
  * Mixed batches on DSA: each batch is one 2 MiB THP + sixteen
    4 KiB pages.
  * Provider removal under load: SDXI unbind, DSA work-queue disable
    and DSA device unbind, 20 runs each.
  * Injected descriptor faults on SDXI:
    - A test-only debug build of dcbm points one copy descriptor of a
      batch at an unmapped IOVA (SDXI in an IOMMU DMA domain).
    - The descriptor faults and stops its SDXI context, so its
      completion never arrives.
    - Done with 1 dead descriptor, and with 16 at once (one per
      channel).
    - Load during move_pages(): 4 processes moving 64 MiB each, or
      1 GiB calls.
    - Load during reclaim demotion: a 144 GiB fill of a 128 GiB DRAM
      node.
    - Load during NUMA hint-fault promotion: 8 faulting tasks.
  * Forced completion timeouts on DSA, 20 runs:
    - A DSA page fault completes with an error instead of hanging, so
      the same injection does not apply there.
    - Instead, the debug build makes one batch time out, with its
      descriptors finished or still in flight.
- Configurations alternated within one boot, unless marked otherwise.
- Numbers are medians of 3 runs. Data checks found 0 mismatches.

> 2. SDXI as a second migrator [11]. SDXI is a generic memcpy engine
>    without DMA_PRIVATE, so channel acquisition uses dma_find_channel()
>    rather than dma_request_chan_by_mask(); I have a local DCBM variant
>    working and will post once SDXI settles.

On Follow-up 2 in your cover letter [6]:
- v6 works with SDXI v4 [7] out of the box without dma_find_channel().
- When no shared-pool client holds a memcpy device, the DMAengine core
  marks it private automatically on the first exclusive channel request
  (even though SDXI does not set DMA_PRIVATE at probe).

What I saw and where it comes from
----------------------------------
1. Channel lifetime: per-batch allocation vs. holding channels
   What I saw:
   - 2 MiB SDXI move_pages(), each migrate_pages() call moving one
     THP (CPU copy 15.63 GB/s):
     * v6: 4.42 GB/s on 1 channel, 4.41 GB/s on 8.
     * Held channels: 26.25 GB/s on 1 channel, 25.63 GB/s on 8.
   - 2 MiB SDXI DAMON migrate_cold (CPU copy 20.70 GB/s):
     * v6: 41.38 GB/s on 1 channel, dropping to 33.09 GB/s on 8.
     * Held channels: 43.02 GB/s on 1 channel, 43.21 GB/s on 8.
   - 2 MiB SDXI DAMON migrate_hot (CPU copy 14.36 GB/s):
     * v6: 37.43 GB/s on 1 channel, dropping to 28.98 GB/s on 8.
     * Held channels: 40.88 GB/s on 1 channel, 41.59 GB/s on 8.
   - SDXI NUMA hint-fault promotion, median fault (CPU copy 147 us
     for a 2 MiB THP, 4 us for a 4 KiB page):
     * v6: 479 us for 2 MiB, 424 us for 4 KiB.
     * Held channels: 67 us for 2 MiB, 13 us for 4 KiB.
   - SDXI unbind under move_pages() load:
     * v6: every run warned (19/19 runs with a log), and 4 of 20 runs
       reset the machine. The warnings were of two kinds:
       - a channel request reached the provider while it was being
         torn down (ida_free WARN in its channel allocation, once
         followed by a NULL pointer dereference);
       - a batch still held its channel when the provider unregistered
         it ("... called while 1 clients hold a reference").
     * Held channels, with the bus-unbind notifier shown in my reply
       to 4/5: 20/20 clean.
   - DSA work-queue disable and device unbind under load:
     * v6: under this load it blocks on a full work queue first
       (section 2). On a lighter load, idxd warned that v6 still held
       a channel of the work queue being disabled.
     * Held channels, with the same notifier: 20/20 each, 0 WARNs.

   Where it comes from:
   - v6 requests and releases up to the configured channel limit
     (nr_dma_chan) on every batch, splitting the batch across them.
   - On SDXI, each channel request and release starts and stops a
     hardware context over MMIO and the admin ring.
   - So the per-batch cost depends on the provider: it is large where a
     channel request starts hardware state, as on SDXI.
   - Because move_pages() and NUMA hint faults pass one folio per
     batch, v6 uses only one channel per batch and pays a hardware
     context start/stop for every single folio.
   - On multi-folio DAMON batches with 8 channels (nr_dma_chan=8),
     starting and stopping 8 contexts on every batch takes 23-25 % of
     migrate_pages() time (vs. 4 % when starting/stopping 1 context),
     which accounts for the whole 1 -> 8 channel drop.
   - Holding channels while offloading is enabled (offloading=1)
     eliminates that per-batch context setup. With held channels, 1 and
     8 channels both reach about 43 GB/s on DAMON migrate_cold.
   - A 4 KiB hint fault still takes 13 us with held channels, against
     4 us with CPU copy, so small folios are better left to the CPU on
     this path.
   - A per-batch request can start while the provider is being torn
     down, and a batch in flight holds its channel across the unbind;
     the WARNs above show both. Held channels are exposed to the same
     unbind for as long as they are held. In every case the client has
     to drop its channels before
     the provider tears them down, and the DMAengine core has no
     removal callback that tells it to.
   - Registering a bus-unbind notifier to drain in-flight batches and
     release held channels (with your channel-reference fixes [4])
     passed 20/20 SDXI unbinds and 20/20 DSA work-queue disables plus
     20/20 device unbinds with 0 WARNs:

  workload / test             | CPU copy   | v6 (1/8 ch) | held (1/8 ch)
  ----------------------------+------------+-------------+--------------
  SDXI move_pages 2M (GB/s)   | 15.63      | 4.42 / 4.41 | 26.25 / 25.63
  SDXI DAMON cold 2M (GB/s)   | 20.70      |41.38 / 33.09| 43.02 / 43.21
  SDXI DAMON hot 2M (GB/s)    | 14.36      |37.43 / 28.98| 40.88 / 41.59
  SDXI hint fault 2M/4K (us)  | 147 / 4    | 479 / 424   | 67 / 13
  SDXI unbind under load      | -          | 19/19 WARN  | 20/20, 0 WARN
  DSA WQ disable / dev unbind | -          | see above   | 20/20 + 20/20

   The code-level details and a question on channel-holder
   notification follow in my reply to 4/5.

2. Completion ordering: ordered (SDXI) vs. unordered (Intel DSA)
   What I saw:
   - On Intel DSA with held channels, in mixed batches (one 2 MiB THP
     + sixteen 4 KiB pages), when the last descriptor's callback ran,
     the hardware completion record of at least one earlier descriptor
     was still unwritten in 172/438 batches (39 %) on 1 channel and
     162/1740 (9 %) on 4 channels, on a kernel with lock debugging. On
     a kernel without it the rates were 14.1 % and 1.1 %.
   - With completion counted on every descriptor, 0 of 3266 channel
     lists (the descriptors of one batch on one channel) completed
     early, in the same boot.
   - On a 4 KiB demotion run with 1 held DSA channel, migration blocked
     in 5/5 runs after 109 folios, with all 128 work-queue descriptors
     allocated, vs. 0/5 blocked runs (at most 32/128 in use) with
     per-descriptor interrupts.

   Where it comes from:
   - v6 sets an interrupt and completion callback only on the last
     descriptor of each channel's scatter-gather list.
   - That relies on in-order completion. It holds on ordered engines
     like SDXI, which fences its interrupt descriptor behind all
     earlier descriptors.
   - Out-of-order engines like Intel DSA (Karim's v5 point [5]) can
     finish small 4 KiB copies at the end of a batch and run the
     callback while a 2 MiB copy at the front is still running.
   - In addition, the DSA driver frees a software descriptor on normal
     completion only when that descriptor requested an interrupt.
   - Requesting an interrupt and counting every descriptor on unordered
     channels eliminated both early completion (across 3266 channel
     lists) and descriptor exhaustion on DSA, while keeping one
     interrupt per channel list on SDXI:

  DSA test (held channels)    | last-descriptor     | per-descriptor
  ----------------------------+---------------------+-------------------
  mixed 2M+4K early (1/4 ch)  | 39 % / 9 %          | 0 / 3266 lists
  4K demotion WQ exhaustion   | 5/5 blocked         | 0/5 blocked

   The diff follows in my reply to 4/5.

3. Timeouts and fault recovery with held channels (SDXI, DSA)
   What I saw, per recovery step:
   - Replace a faulted channel (1 faulted channel among 16, 1 GiB
     move_pages() calls of THPs):
     * Kept in the pool: 645 s for the first call, 655 s for each
       later one.
     * Replaced after its timeout: 10.4 s, then 0.05 s per call.
   - Drain failed channels in parallel (4 processes moving 64 MiB
     each, 16 channels):
     * v6's one-by-one cleanup, 16 faulted descriptors: 140.4-140.5 s
       per round of the four moves.
     * One-by-one cleanup, function-wide errors (GSV_ERROR, 7 events
       across boots): 183-323 s per round, with hung-task reports.
     * Parallel drain: 20.1-20.3 s per round, and all 16 function
       errors within 20.52 s with 0 hung tasks.
     * Parallel drain from reclaim demotion: 8/8 runs clean, with the
       drain on a WQ_MEM_RECLAIM workqueue.
   - On DSA with idxd v2, a forced timeout on a held channel recovered
     in 20/20 runs. Without Vinicius's 7/8 [3] it never did (2/2).
   - Still open: on the NUMA hint-fault path, 1 faulted descriptor
     stalls all 8 faulting tasks for 19-20.5 s (up to 30.5 s with 16).

   Where it comes from:
   - A faulted SDXI descriptor stops its context, so no completion
     arrives and dcbm waits out its 10 s timeout.
   - A faulted channel left in the pool makes every later batch on it
     repeat that wait.
   - One-by-one cleanup adds a drain of up to 10 s per failed channel.
     Parallel drain overlaps them into one 10 s window:

  SDXI fault test (16 ch)     | without the step    | with the step
  ----------------------------+---------------------+-------------------
  replace: 1 fault, 1G moves  | 645s, then 655s     | 10.4s, then 0.05s
  drain: 16 dead (4x64M load) | 140.4-140.5s (3/3)  | 20.1-20.3s (3/3)
  drain: function error       | 183-323s, hung (7)  | <=20.52s, 0 (16)
  reclaim demotion, 1 dead    | -                   | 8/8 clean
  hint fault, 1 / 16 dead     | -                   | 19-20.5s / 30.5s

   The code-level details and the fallback-policy questions follow in
   my reply to 4/5.

How to proceed
--------------
- In a reply to patch 4/5 that follows this one, I give the inline
  code context, the small unordered-completion diff, and the design
  questions for each of the three topics above.
- I see your migration refactor [8] reworks the batch path that v6
  hooks into. Its RFC version also suggested that migrate_control
  could carry the copy-engine choice. I am happy to re-run these
  tests on v7 once it is rebased on that work.
- Would you like to fold the unordered-completion check into v7 for
  providers like Intel DSA, and have me post the held-channel and
  fault-recovery changes separately as a stacked RFC?

Thanks,
Ravi

[1] https://lore.kernel.org/linux-mm/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[2] https://lore.kernel.org/all/20261012-wt-idxd-fixes-v1-0-30a35a445077@intel.com/
[3] https://lore.kernel.org/all/20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com/
[4] https://lore.kernel.org/all/20260822-dmaengine-kref-fix-v5-0-d4a4ee47d927@amd.com/
[5] https://lore.kernel.org/all/20260619160725.lfcxrbj5go67qy6u@wrangler/
[6] https://lore.kernel.org/all/20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com/
[7] https://lore.kernel.org/all/20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com/
[8] https://lore.kernel.org/all/20261119-migrate-refactor-shivank-v2-0-f4535bd0bc52@amd.com/
