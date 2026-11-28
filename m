Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906791;
	b=OI1gHZzIbH3QRgMRWgaErNxYA8m7m/G7jJwqi58HsRcxVUis6yVfQjuro1g3mTd0RSCF
	 PWhsnXxRGbKg5R/j3UHvr1oJN77nRtCprSRs7KZU5y5VsoDIkgMjQ1hi4dWZ4xagShuRw
	 IRAPhfqaw0JJ7OxouRIpbgKVW7pidRkdhiMAMeoweGESv6MgoUNZEaC9XL0ZfjfYYNNpT
	 oG2w40AZb06nBrAhtOuNaSmkEpsPaT4VixucneNaiB0xSX66ZU8ImGwXFNZBhe7vFR9aX
	 UoDCuoSzU9F3YykcbvRMRrITiEVxYMbP9RAEBGEGOMe6oDOIp33SQwzkiuHCMbpdK/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=HOFenBOczxZpwyQb2YPLrGrSruYpUJCLaeLC3BvKxkU=;
	b=fEIZvrNNfmMV8hmKc9TVrrncRrXC/QCfMpCbJxzT8EkC5+8QSLuxbHUQIhA8DTqeSXqr
	 V8CwTn6ozRP6L+/dXi2BCJ7Q/N7NU6vuud4RrJarXTUp+T+uu6vYwxNA8Fl9kYD40VqVr
	 0l5XxmOJ/KN0gRdq9RwDOZ7k2SDzgcCQXtPzQ7aqyUvBYoDtuQN5P/7zlfqtK47FSUZld
	 2dqQlISNyL9lJMO2vqqjMydbYi3DI1iv18T5dFz9KeN1hd76C029nScNZNKNaWOivExmt
	 9G/ZDkThf4KFLkWwQHES67zHJHZ78FJ2s81tJiHOKYdX17oMrkaHHcGbA6qq+draxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmBVktuf;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3969B606A323
	for <dmaengine@vger.kernel.org>; Sat, 28 Nov 2026 22:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3969B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmBVktuf
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso3700501d50.0
        for <dmaengine@vger.kernel.org>; Sat, 28 Nov 2026 14:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795906789; x=1796511589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOFenBOczxZpwyQb2YPLrGrSruYpUJCLaeLC3BvKxkU=;
        b=EmBVktufrSdcRcwe0XIJiL7bavNua0d2wmib9KcC/UWuwhWbXxp/5hm/mlNdKLHEPx
         07h/L5AdidfHX7IEpCFQPpedk+NcP53WbY+xmrG5jAN3koLdHJ92iVfKA085w74MvHeu
         C/Hc6lmpKbzpq9g8sh0qt8aJaiMESlZFN2LEkJ1S+uTURUFLsL05eavw5JQEwLxiMpC7
         LkQKr4RWKcq11y2U/+2DiFOqkP4UVMqaytsbH/EPFbphJINcAi4fQgVkPYahzfX/xNrW
         mee/qk4qw4hdLHQVnrbO0YCxpO3wqaZc2/4RoJwTrOocCAktqKMH0vy/iEBc4LVF0nz0
         sYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906789; x=1796511589;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOFenBOczxZpwyQb2YPLrGrSruYpUJCLaeLC3BvKxkU=;
        b=G/SsOzXe6n6UvnCH7ipAleSRMoQjpURve1evBxiOm8Vg3nF4y7kHTTQeedVmLiO0NM
         UDULn2EqShGQDzke7eq/7S++G1lhL/D33C/0kt09mZLOfohKK2/vhIsoHc/abCljzLpq
         Ri4P6DTAlyy3+PT41YC+hwuDxc3c3YyPC5g95GS8x1q6ic0C90XV4cp/5s2HtfaZmALz
         CNtlwp3A9ebvFBuHL7L6u9Q7B/9w12Z8QxIEK9z4/kmqe8gYYfg5L4T1Ao9RMYtX07Iq
         Dc8aExuiIouGVsDXaJfYPBmk/2xrq+uw3eIG2WqSzVM66H6yI33SjOaUvquORNCExNOI
         +H+Q==
X-Forwarded-Encrypted: i=1; AL+hErEBBldSCwwhSrfiU1S8u9NjTSo60V2qPjx0Oblk8jNfDunIlhZ8o66IZOwN0YsVR1L2dja9XW3x8tQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bCk7V13MbjL2xrKQu8sIeTRwl0ME7rkqYhpUU0wufJsevvGMr
	bXYtDk2RZZJ5QRV7woi9KA0tzClvmLqM/CTRuXGQknQkBsgQ2k0P8Sk=
X-Gm-Gg: AZFdTZfGvasIpEsaCgSwwwQSF+32A0pWg9jL5I1xapCdtuBoVIXi/iI4RkVslpfmQi8
	0f30NxgP7VkQGOpaUrYk147iQKRZqqXMi1ej35bengjvt6W3Pe1ewmLHA/BlhkMxS+JmBXBWZnU
	fUKR27cldd40GWt1RkgVMLBYBQfWNTRNclsbk157SrIY4rgwMC+s3KlkmSKiCoTglWowiLSeMah
	S+SR8wJCqYf9OFGm9zNspDT29H/95OMtmEW2PmDaWA/OvD+FbsrGJz507FLbj+s2tLHw1fKynsl
	SBA5q42ZZvaAhjRU7K5iZKcAtlhGx0cK1gfE2JkYUGS/p6yu0HNA80gI07P+wxSP2Cn/gBuF9No
	oGZo5bJLgpNJEghuuJYFb3o5NYPLZGgwF3bfz3NkrB6Oruui0U+os0XlCTzU7oHH6bYiAK3rl65
	dRTVwuQQ18/KxZYqL6Alpa89QX/KcN+U0BVHbAE3bvAwViYwobK5yOMy926OG6nSGyBgDojF1ay
	91UzqAdZz6MrVtRGlU8BiraQVY6PymJnE6BKxYkxj4L3MJRPtMoc1fNW6rTYZECArRMzbebUQ/a
	zyTUzIG3gLvklqOgY703/ANUSsshx70zHt+PMCMJFq1/f2mwmAbPg2wLIDNPpElubFGinlQPmEX
	MHHfwDDY0b1G15w==
X-Received: by 2002:a05:690c:b05:b0:8b3:5d3:4f17 with SMTP id 00721157ae682-8b520329c48mr126809667b3.2.1795906789245;
        Sat, 28 Nov 2026 14:59:49 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:930:7703:322a:a2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm108711087b3.39.2026.11.28.14.59.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 14:59:48 -0800 (PST)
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
Subject: Re: [PATCH RFC v6 4/5] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Sat, 28 Nov 2026 14:59:43 -0800
Message-ID: <20261128225943.66318-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260630-shivank-batch-migrate-offload-v6-4-da95d7e8b8a2@amd.com>
References: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com> <20260630-shivank-batch-migrate-offload-v6-4-da95d7e8b8a2@amd.com>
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

On Tue, 30 Jun 2026 07:28:40 +0000, Shivank Garg wrote:
> Add a simple DMAEngine-based migrator that plugs into the page
> migration copy-offload infrastructure and batch-copies folios via
> DMA memcpy channels. It is intended for testing the offload plumbing
> and as a template for future migrators (SDXI, multi-threaded CPU copy,
> etc.).

Hi Shivank,

Following my test report in reply to the cover letter [1], below are
the code-level findings on dcbm.c. They cover completion ordering,
channel lifetime and fault recovery, each with a design question.

The setup, the configurations compared and all results are in [1].
Each section below names the result it explains and refers to [1]
for the numbers.

1. Completion ordering on out-of-order channels (Intel DSA)
-----------------------------------------------------------
> + if (i == work->src_sgt->nents - 1) {
> + tx->callback = dma_completion_callback;
> + tx->callback_param = work;
> + }

What I saw ([1], section 2):
- On DSA, the last descriptor's callback ran while earlier copies in
  the same channel list were still in flight.
- On a 4 KiB demotion run, the DSA work queue filled up and migration
  blocked.
- Counting completion on every descriptor (the diff below) removed
  both.

Where it comes from:
- submit_dma_transfers() sets DMA_PREP_INTERRUPT and
  dma_completion_callback only on the last descriptor of each
  channel's scatter-gather list.
- On ordered engines such as SDXI v4, that is enough. The driver
  appends a fenced interrupt descriptor when DMA_PREP_INTERRUPT is
  set, so the last callback implies the earlier descriptors are done.
- Intel DSA advertises DMA_COMPLETION_NO_ORDER (Karim's v5 point [2]).
  Trailing 4 KiB copies can finish, and run the callback, while an
  earlier 2 MiB THP copy is still in flight.
- The DSA driver also frees a software descriptor on normal completion
  only when it was prepared with DMA_PREP_INTERRUPT. Without it, the
  work queue fills up.
- The diff below requests an interrupt and counts every descriptor on
  DMA_COMPLETION_NO_ORDER channels:
  * work->pending reserves one count for the last descriptor;
  * it is incremented before each earlier descriptor is submitted;
  * ordered engines still get a single interrupt per channel list.

  @@ -173,14 +173,19 @@ static int submit_dma_transfers(struct dma_work *work)
    struct dma_async_tx_descriptor *tx;
    unsigned long flags = DMA_CTRL_ACK;
    dma_cookie_t cookie;
  + bool no_order, last;
    int i;

  + /* Last-descriptor callback covers earlier ones only on ordered channels. */
  + no_order = dma_has_cap(DMA_COMPLETION_NO_ORDER,
  +       work->chan->device->cap_mask);
    atomic_set(&work->pending, 1);

    sg_src = work->src_sgt->sgl;
    sg_dst = work->dst_sgt->sgl;
    for_each_sgtable_dma_sg(work->src_sgt, sg_src, i) {
  - if (i == work->src_sgt->nents - 1)
  + last = i == work->src_sgt->nents - 1;
  + if (last || no_order)
    flags |= DMA_PREP_INTERRUPT;

    tx = dmaengine_prep_dma_memcpy(work->chan,
  @@ -192,7 +197,9 @@ static int submit_dma_transfers(struct dma_work *work)
    return -EIO;
    }

  - if (i == work->src_sgt->nents - 1) {
  + if (last || no_order) {
  + if (!last)
  + atomic_inc(&work->pending);
    tx->callback = dma_completion_callback;
    tx->callback_param = work;
    }

Question: would you include this check in v7 to handle unordered
providers (Intel DSA) until device_prep_dma_memcpy_sg() lands, while
keeping a single interrupt per channel list on ordered providers?

2. Per-batch channel allocation vs. holding channels across batches
-------------------------------------------------------------------
> + max_channels = min3(READ_ONCE(nr_dma_channels), nr_folios,
> +    (unsigned int)MAX_DMA_CHANNELS);

[...]

> + for (i = 0; i < max_channels; i++) {
> + works[actual_channels].chan = dma_request_chan_by_mask(&mask);
> + if (IS_ERR(works[actual_channels].chan))

[...]

> + dma_release_channel(works[i].chan);

What I saw ([1], section 1):
- On SDXI, v6 is slower than CPU copy for move_pages() of THPs, and
  slower on 8 channels than on 1 for DAMON migrate_cold.
- On SDXI NUMA hint faults, v6 makes each promoting fault slower than
  CPU copy.
- On SDXI unbind under load, v6 warned in every run.
- Holding channels while offloading is enabled removed all three.

Where it comes from:
- Each batch requests and releases up to nr_dma_chan channels. The
  count is capped by the number of folios (min3() above), and the
  folios are split across the channels.
- On SDXI v4, each request and release starts and stops a hardware
  context.
- move_pages() and hint faults pass one folio per batch. So they pay
  a context start and stop for every folio.
- On 8 channels, dma_request_chan_by_mask() plus dma_release_channel()
  take 23-25 % of the time inside migrate_pages() on DAMON batches
  (4 % on 1 channel). That accounts for the whole 1 -> 8 drop.
- Requesting channels per batch does not avoid provider removal. The
  v6 unbind runs showed two kinds of WARN:
  * dma_request_chan_by_mask() in the loop above reached
    sdxi_dma_alloc_chan_resources() while the provider was being torn
    down, and its unwind hit an ida_free WARN;
  * a batch still held its channel when the provider unregistered it
    ("__dma_async_device_channel_unregister called while 1 clients
    hold a reference").
- So with either channel model, the client has to stop using a
  provider's channels before the provider unbinds (or, on DSA, before
  an idxd work queue is disabled). The DMAengine core has no removal
  callback that tells it to.
- My prototype handles this on the client side:
  * it acquires channels at enable time with a provider filter;
  * it registers BUS_NOTIFY_UNBIND_DRIVER notifiers on the provider
    and child buses;
  * the notifier drops a provider's channels after in-flight batches
    finish (with your dma_chan_put() fixes [3]).

  chan = dma_request_channel(mask, dcbm_chan_filter, NULL);

  case BUS_NOTIFY_UNBIND_DRIVER:
  dcbm_drop_dev(dev, true);
  break;

Question: since dcbm needs to handle provider removal with either
channel model, would you and Vinod prefer a DMAengine core callback
that notifies channel holders before channel unregister / work-queue
disable, or client-side bus notifiers in dcbm as above?

3. Timeouts, faulted channel recovery and CPU fallback policy
-------------------------------------------------------------
> + if (works[i].mapped)
> + dmaengine_terminate_sync(works[i].chan);

What I saw ([1], section 3):
- On SDXI, a faulted descriptor makes every later batch on its
  channel wait out the timeout.
- With several failed channels, v6's one-by-one cleanup adds a drain
  per channel and led to hung-task reports.
- Replacing failed channels and draining them in parallel kept rounds
  near 20 s.
- On the NUMA hint-fault path, one faulted descriptor still stalls
  every faulting task for about 20 s.

Where it comes from:
- After an SDXI address fault, the context stops before the trailing
  interrupt descriptor, so the callback never runs.
- tx_status() reports DMA_ERROR 0.1-0.2 ms after submission. dcbm does
  not poll it, and waits for wait_for_completion_timeout() to expire
  (10 s).
- A faulted channel kept in the pool repeats that wait for every
  batch sent to it. A 1 GiB move_pages() call is 512 single-THP
  batches, round-robin over 16 channels, so 32 of them land on the
  dead channel. The first waits 10 s; each later one waits 10 s plus a
  10 s drain: about 645 s per call.
- In v6, cleanup_dma_work() then calls dmaengine_terminate_sync() on
  each affected channel in turn:
  * each waits up to 10 s in sdxi_dma_synchronize();
  * 16 failed channels cost 130 s;
  * when the whole function has stopped, the channel releases that
    follow also run one by one, about 2.4 s each.
- Calling dmaengine_terminate_async() on all failed channels, and
  running their dmaengine_synchronize() in parallel, overlaps the
  drains into one 10 s window. The work runs on a WQ_MEM_RECLAIM
  workqueue, so it is safe when dcbm is called from kswapd on
  demotion.
- dma_release_channel() is deferred to a background work item. The
  same work item re-requests replacement channels (the refill).
- When the refill gets back fewer channels than it released, offloading
  is marked degraded and batches use CPU copy:

  /* Fewer channels re-acquired than failed channels just released. */
  if (dcbm_nr_chans - nr < replaced) {
  dcbm_degraded = true;

- A refill shortfall has two possible causes:
  * the provider function is in an error state;
  * another DMAengine client took the freed channels during the
    refill.
- I forced the refill to fail on a healthy function (3 runs each):
  * Without the degraded mode: dcbm carried on with 15 of 16
    channels at the same rate.
  * With the degraded mode: dcbm went to CPU copy until offloading
    was re-enabled.
- On the hint-fault path, the faulted channel stays in the round-robin
  until its first timeout. Each faulting task's next single-folio
  batch lands on it, and waits the 10 s timeout plus a 10 s drain.

Question: when failed channels cannot be replaced after a timeout,
which should dcbm do?
- Stay on CPU fallback until offloading is re-enabled.
- Carry on with the channels it still holds, and retry with a backoff.
- Rely on error reporting from the provider, so it can tell a failed
  function from a busy one without waiting out the 10 s timeout.

And should MR_NUMA_MISPLACED stay out of offload until failures are
detected sooner, for example through a copy-engine choice carried in
migrate_control, as your migration refactor RFC suggested?

Thanks,
Ravi

[1] https://lore.kernel.org/all/20261128224616.66122-1-ravis.opensrc@gmail.com/
[2] https://lore.kernel.org/all/20260619160725.lfcxrbj5go67qy6u@wrangler/
[3] https://lore.kernel.org/all/20260822-dmaengine-kref-fix-v5-0-d4a4ee47d927@amd.com/
