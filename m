Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221192;
	b=Ap7nhWgmBDg/eKnIV/4MYZfWuwCeKBsM8RQ/yGWm2TT2mB2Gi+J1Ed5MbSi0ccOkpCCf
	 17wyMCHNKuafjwO+3iDcv1IS9xO06TjDV/+jTLIqEQnDXtbCndCFeqPPzLE3jSn2OsmUT
	 hzHCSR92PA4olRc0N+HxPfWKF1MV2bELcscEpisvSURUIM67Knh1Ulg4QVMrquVC1nzKh
	 q/FdMe5Nwb3OSRE8bRICOk4dcEAPJVjCe0y9Vuhej4q3lkBrvHoV5aNX75RY2yKdTlNg2
	 vumR/E0s5sawW2Cu/BLPmDuMoTMFdEyZO2XzdircxtxXP3cvCvVIdHrPz3rBNx4wIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=z4ycNy2eD8NiVYInQ0dz0BKhI6uptK9knE0UbFysGxI=;
	b=KWIQTmHf9Gn90JvHXGauyHAE6cJdg12Ka4mk63b6zmbAfBGw6xsK7fDPkqrGh57406dH
	 4QgV9fYYPFT0wf92gNaY/jQQgQIqPHEVV9NKWdFIAeztwVe4d2DA5KZ+HVBMs6BJds0Z2
	 F+eJ5jKlyFWrr0p1nDqtgwb//5Zzk9CtyJmZbhY0i9XHevfozWiyP5CzelUal8oL/igYI
	 UMNUt6awtFElkkKdqkpV3wSnQXtrVbeG9dTht3zL3y/yhYuBDP/saEyQLlksyWGMw6jpm
	 9OGZSeU9QEPE1j+zXqCY4EfgLDfS91CCeI0GXWcUzIM7CS+06TY0Kd67CBwpZHY4Q/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIhxZXi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F965606A327
	for <dmaengine@vger.kernel.org>; Wed,  2 Dec 2026 14:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIhxZXi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28C661F000C1;
	Wed,  2 Dec 2026 14:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221192;
	bh=z4ycNy2eD8NiVYInQ0dz0BKhI6uptK9knE0UbFysGxI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QIhxZXi9ANhkGEGiEiOU2SxyNUV/2TUW8Zwz3iqTD6u/jMXc4vRONfR2RaHtFf5uw
	 Esj4ksJ/fw71Ytzhv+CFtVgmMdpxthWbMEADSf/7sfEF4FIXvTMOcy1nG3l55jx/3n
	 bcLfRAFF8PeTPCnVMLE6Fs2D0PMi7MNGbLHMt2Mq8JHYjgKdb6mEC5mFwlVB3a4f6x
	 avpWLDrV6Drt5IdBOVMORU+Xf966of19sl2kO3+TGVXnnAgDPIJkc9CnOtB7difJUj
	 LBXqRbfXNL3zRvNKnXCvAhjTWRxXyUOGv1tH68+wW3djB/080uU3eySM9cT/vye0f/
	 Du7Ra4t7aOLZw==
Message-ID: <sashiko-outbox-245939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy
 driver (dcbm)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Byrne" <daniel1.byrne@intel.com>, "Shivank Garg" <shivankg@amd.com>, "Ravi
 Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Karim Manaouil" <kmanaouil.dev@gmail.com>, "Frank
 van der Linden" <fvdl@google.com>, "Teja Vojjala" <tejavojjala@google.com>, "Pravin
 Tamkhane" <pravintamkhane@google.com>, "Kinsey Ho" <kinseyho@google.com>, "Wei
 Xu" <weixugc@google.com>, "Matthew Wilcox" <willy@infradead.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Vinod Koul" <vkoul@kernel.org>, "Bharata B Rao" <bharata@amd.com>, "SeongJae
 Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Xuezheng
 Chu" <xuezhengchu@huawei.com>, "Yiannis Nikolakopoulos" <yiannis@zptcorp.com>, "Dave
 Hansen" <dave.hansen@intel.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Rik van
 Riel" <riel@surriel.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, "Fan Ni" <nifan.cxl@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Nathan Lynch" <nathan.lynch@amd.com>, "Frank
 Li" <Frank.li@nxp.com>, "Dan Williams" <djbw@kernel.org>, linux-mm@kvack.org, "Mike
 Day" <michael.day@amd.com>, dmaengine@vger.kernel.org, "Vinicius Costa
 Gomes" <vinicius.gomes@intel.com>, "Frank Li" <Frank.Li@kernel.org>, "Dave
 Jiang" <dave.jiang@intel.com>
In-Reply-To: <20261201141259.2124188-5-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-5-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:19:49 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drivers/migrate_offload: premature registration in
  offloading_param_set()
--

commit 756c8331350631160d2eb5687889ba87ecc81d24
Author: Shivank Garg <shivankg@amd.com>

drivers/migrate_offload: add DMA batch copy driver (dcbm)

This commit adds a DMAEngine-based batch folio copy driver (dcbm) that
plugs into the page migration copy-offload infrastructure, controlled via
module parameters.

> diff --git a/drivers/migrate_offload/dcbm/dcbm.c b/drivers/migrate_offloa=
d/dcbm/dcbm.c
> new file mode 100644
> index 0000000000000..bacbcc6891711
> --- /dev/null
> +++ b/drivers/migrate_offload/dcbm/dcbm.c
[ ... ]
> +static const struct migrator dma_migrator =3D {
> +	.name =3D "DCBM",
> +	.offload_copy =3D folios_copy_dma,
> +	.owner =3D THIS_MODULE,
> +};
> +
> +static unsigned long dcbm_reason_mask =3D MIGRATE_OFFLOAD_REASONS_ALLOWE=
D;
> +
> +/* offloading: enable/disable DMA migration offload */
> +static int offloading_param_set(const char *val, const struct kernel_par=
am *kp)
> +{
> +	bool enable;
> +	int ret;
> +
> +	ret =3D kstrtobool(val, &enable);
> +	if (ret)
> +		return ret;
> +
> +	mutex_lock(&dcbm_mutex);
> +	if (enable =3D=3D offloading_enabled) {
> +		mutex_unlock(&dcbm_mutex);
> +		return 0;
> +	}
> +	if (enable) {
> +		ret =3D migrate_offload_register(&dma_migrator,
> +					       READ_ONCE(dcbm_reason_mask));
> +		if (ret) {
> +			mutex_unlock(&dcbm_mutex);
> +			return ret;
> +		}
> +		WRITE_ONCE(offloading_enabled, true);
> +	} else {
> +		migrate_offload_unregister(&dma_migrator);
> +		WRITE_ONCE(offloading_enabled, false);
> +	}
> +	mutex_unlock(&dcbm_mutex);
> +	return 0;
> +}
> +
> +static int offloading_param_get(char *buffer, const struct kernel_param =
*kp)
> +{
> +	return sysfs_emit(buffer, "%d\n", READ_ONCE(offloading_enabled));
> +}
> +
> +static const struct kernel_param_ops offloading_param_ops =3D {
> +	.set =3D offloading_param_set,
> +	.get =3D offloading_param_get,
> +};
> +module_param_cb(offloading, &offloading_param_ops, NULL, 0644);
> +MODULE_PARM_DESC(offloading, "Enable DMA migration offload (0/1)");
[ ... ]
> +/* reason_mask: set of MR_* reasons this migrator handles */
> +static int reason_mask_param_set(const char *val, const struct kernel_pa=
ram *kp)
> +{
> +	unsigned long mask;
> +	int ret;
> +
> +	ret =3D migrate_offload_reason_mask_parse(val, &mask);
> +	if (ret)
> +		return ret;
> +
> +	mutex_lock(&dcbm_mutex);
> +	WRITE_ONCE(dcbm_reason_mask, mask);
> +	if (offloading_enabled)
> +		migrate_offload_set_reason_mask(&dma_migrator, mask);
> +	mutex_unlock(&dcbm_mutex);
> +	return 0;
> +}

[Severity: High]
Can registering dma_migrator directly from offloading_param_set() leave a
dangling pointer to dma_migrator and folios_copy_dma() if module loading
fails?

During load_module(), parse_args() invokes offloading_param_set() while
the module is still in MODULE_STATE_COMING, before remaining module
parameters are validated and before mod_sysfs_setup() or dcbm_init() run.
If "offloading=3D1" is followed by an invalid parameter (such as
"nr_dma_chan=3D99"), load_module() aborts and frees the module memory
without calling dcbm_exit(), causing a use-after-free on the next
offloaded page migration.

When CONFIG_DCBM_DMA=3Dy, module_param_cb() also runs at level -1 during
start_kernel() -> parse_args() with interrupts disabled and before
mm_core_init() initializes the slab allocator, so passing
"dcbm.reason_mask=3Dcompaction,demotion" on the kernel command line calls
migrate_offload_reason_mask_parse() -> kstrdup(..., GFP_KERNEL) before
kmalloc caches exist, and "dcbm.offloading=3D1" calls static_call_update()
before poking_init().

In addition, because dma_migrator sets .owner =3D THIS_MODULE, calling
migrate_offload_register() from within dcbm pins its own module reference
count via try_module_get(THIS_MODULE), so rmmod fails with -EBUSY while
offloading is enabled and the unregister path in dcbm_exit() is never
reached.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201141259.2124=
188-1-daniel1.byrne@intel.com?part=3D4
