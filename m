Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907536;
	b=hFl6TeZPtTYDt+oFqzEDxw96N3A7tscdu6fneYJZ99gaWiAnR6Y6fcxBPV4xR1VRQPTV
	 xQnH2iVgVsFLmP6B0WrHMhvf2eZJcUdiEn0OwVU7/keI4h5E4K6lHMpzVUt98rUWUJJWS
	 yiHMDVmWoUJlo3j/mqxPpue0T31opFucBliJP1aw0973292I5UfQ2xQZ2X+2SPkSj5ax5
	 lhooOG4ntF0el8e3PKsB3wtanxEb0koXX/GEmEyyuqiMN7nXww42xfG5pThLkerzjl/ct
	 HfpawjlHU5nmoYRmWWzr9IZJRwbd43a5rmlC2Urdoo4g1reJvmTlaYsJ1aWVT/Ti91g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
	b=smEEZ+a35KNU1nuzUNFB3EmmwdNpuzFM60h7xRXnRRdmnIa+mKFaVm4KwPWHsLx0Nly9
	 CRBTiNbCMexUe8++yYgt1ZboBQbIfbK4QgB0oUlCLwq/BxtUPmaFtOW+WAr6Ic+oX/k8A
	 yQuXQxClLBXCXGGZbnrKpjlbuajweN5lCHd+KV3AQd8zspTu97qEAawDa6+MvrmD+cqY6
	 OTe0yKBVkIiyQ5lXXZF44vJXHi2tHiabDy5CrpSSW147vCXTHDEJ7enMMuUkUFyJIcpK3
	 jnwEZuy+eGwMfvELF/KWE9xmHFSTwlIcTK0cyp63pNisUemv4BJU8W8UwxRcGmj3ksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svtgDLNy;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF066606A321
	for <dmaengine@vger.kernel.org>; Sat, 28 Nov 2026 23:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF066606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svtgDLNy
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-679b4ca950fso3598152d50.1
        for <dmaengine@vger.kernel.org>; Sat, 28 Nov 2026 15:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795907535; x=1796512335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
        b=svtgDLNy0T24Z5KTNinxGLmKpo/757HvJi66LVxlehTCjgDbAtAsqXvAP/OsELunpG
         Z1rX+yd7zc2YlpWBisULtNuGJ+K3jYr8YrAd0cHz7C2JUyOwGPzdc1lemYJdyhZZJJWz
         8obyp+zsYbMBpeh1wKYyQ9Vw9GVwlt+sx10D8m7cIXfc7/1fEj/cXdqHuybigycO9EWu
         HmTNh+eQhLlw6ZzoNOedisNfUCCQUEOJScQzekkIeoQT3PSsE9fclb8J6fYb+rnTHFQf
         FrEym96o6srEo+YU/HRzsFrgFr4RU/mEF0DXzgycVE1kKmkzv/qCYuW5vAXMJFtUiyXR
         tgKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795907535; x=1796512335;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
        b=XPzGFFu68Pl2IZwDQA0jmah8nWfovSF78jdfE7qZLYDvy60b/8ct2aLwsEG2HbmnjH
         VCdz0WS0in6F9t80HJE4xRhHD3gVRm9RSq/whdmiKiW0Hcci0HykK1eQ1/TU6hVpji95
         611/3j5VJJlJx+doCcHamTDPRciFJ/Ax5SuIS6+49LFhWgGU/ELn+M8RYKNSqt1ah33u
         7Yz+zIrCL7vS0o31P8oKio9qGMXnqNfcfq+LJrG01+0QZvaoH8dbXtYUTdSVbywwBiQU
         fM5LQshbolRREzf2Sl3QbfdicifOaX0gqT/fCgRG468byvVYD8lOIi9K3w5bXpfDZMao
         4jiA==
X-Forwarded-Encrypted: i=1; AL+hErECg51Tod4Q6TLMBqMSfLEX2lshdAOztz86Pxp67BixBRSii3g94mLI0J7eeGN7Pk2Tk80ZFyqaCvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mwbx03Tlgnp3RxAsq05/ts/OCW4LXQmAgmwSN/z8EsqEgBoXg
	NTbPAGpndfcvpObESaRkkOUkRwj4bVTW96AtkW2Of77E9ZIdy5VrGRg=
X-Gm-Gg: AZFdTZfBJanY4V5moklqNX/sJ8REcmCqnONz0w3D2Zq239R6TihCh2l2nxf8KBe7It7
	67B4CMkDIUKGGzcmbpQMR0j62UNe0sSeJgMvKAhSgEWdBSN/XNA3VHEltX1k6QVsl1+JmC3PMNH
	ppPVLISvy43G5H2NEaAz6T09feD41LeKIwqzLI+YPLfPKLP75LLr0WPrBrvN89sOq2iU1OgG5ef
	w7SALI2f7ojFJlEuQHyYekFt1s5z1uj3f3Hbuldfjtu2FYzW5MEvKPhkKyC0lGSgmjmklbdgqCE
	KyKM6B6DwBfyDn6V/QdpN+bqOHlC+ChktnYHlPyOgNMSa0J1fgy8EWuCCCeu4NfIjyTfA8kaUal
	OcfrhnEusGlFmUjMniAYIV1PAK9DlBb5M5c7gEnA4y1tUGjbvBv7YPjQbC1gHjKh59UMEqo9JDe
	1IkTk28o82T52BFjwPtpzTNMIyFZ5o+hAi7Y6W9o2v5wR8qc0aFafjHLgxvm/LK1XC3vfSd9cs8
	I3zmCgenjxZehByhaAcs6VDapq5gDkQmIVWRhdoZHtxYnnjZhf8Hg27r1ITsar4gDQFY8bMWdN+
	eIueZGxtpv5mfvBPKpLZ4+wxXNrDzBZ6bl936O2oyc7t7+IsdezOQoiCpak5y3wpXsda
X-Received: by 2002:a05:690e:4393:b0:67d:a3f0:7dac with SMTP id 956f58d0204a3-67df42cdbafmr6844617d50.14.1795907534852;
        Sat, 28 Nov 2026 15:12:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:930:7703:322a:a2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm13069192d50.10.2026.11.28.15.12.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 15:12:13 -0800 (PST)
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
Date: Sat, 28 Nov 2026 15:12:09 -0800
Message-ID: <20261128231209.66487-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128225943.66318-1-ravis.opensrc@gmail.com>
References: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com> <20260630-shivank-batch-migrate-offload-v6-4-da95d7e8b8a2@amd.com> <20261128225943.66318-1-ravis.opensrc@gmail.com>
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

The diff in section 1 of my reply above lost its indentation on the
way out. Here it is again, with its indentation restored:

  @@ -173,14 +173,19 @@ static int submit_dma_transfers(struct dma_work *work)
        struct dma_async_tx_descriptor *tx;
        unsigned long flags = DMA_CTRL_ACK;
        dma_cookie_t cookie;
  +     bool no_order, last;
        int i;
   
  +     /* Last-descriptor callback covers earlier ones only on ordered channels. */
  +     no_order = dma_has_cap(DMA_COMPLETION_NO_ORDER,
  +                            work->chan->device->cap_mask);
        atomic_set(&work->pending, 1);
   
        sg_src = work->src_sgt->sgl;
        sg_dst = work->dst_sgt->sgl;
        for_each_sgtable_dma_sg(work->src_sgt, sg_src, i) {
  -             if (i == work->src_sgt->nents - 1)
  +             last = i == work->src_sgt->nents - 1;
  +             if (last || no_order)
                        flags |= DMA_PREP_INTERRUPT;
   
                tx = dmaengine_prep_dma_memcpy(work->chan,
  @@ -192,7 +197,9 @@ static int submit_dma_transfers(struct dma_work *work)
                        return -EIO;
                }
   
  -             if (i == work->src_sgt->nents - 1) {
  +             if (last || no_order) {
  +                     if (!last)
  +                             atomic_inc(&work->pending);
                        tx->callback = dma_completion_callback;
                        tx->callback_param = work;
                }

Sorry for the noise.

Thanks,
Ravi
