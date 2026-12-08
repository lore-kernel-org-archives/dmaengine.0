Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734024;
	b=fqMnPcs5yhCnyaLIpQjdYVkRe2ZMa5I1uJh7kLIFP/+T3GTCPERoNUtQIOJqqisDplWR
	 uPc5u9M+/St5yHKwszg1aOkeA3Cf2hTBqgwVdWYwDeqpOJPt4XdrRcPoikACJEKgsTn4j
	 Ij6dvuWu/6950OFQu0eIZGuA2mbt22kYtwfPk8oOflRP8hMD+hYlehOMZeVCQfCUa9oss
	 ZNFZRQNdjNPNgM2HD1Z1qF3hr66yx1Vik5YUAu1mC48q1qySD52BhLSHTA/Y+qVfFbXIy
	 Lu8bb4kNzWIIVepfYOXsY28oVJw3vWGTCBJQHXnx1FtkBz6i85FBDwQEjO+NQ6wkvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q7BjsV7JkzxATdEmoIipnlj3LEyHpmJ/9nqQwbyKFQE=;
	b=GejkopX+lijE4kWgawOFxREJ0p3UqXGRb0HwQLLFYdvtfQ7ZEYtWeOBQP9V1rm0nubpt
	 NNTD36RbMZFCCXBPVeoUjUswWpsVSGwOoGewvwRmqlfHBdpyaoHnJvcJrLzQMCYZka1Fb
	 XqbVBIrfjZ6QboOSfIcfKkTOBoDINGDj9hdNYsIHPJeS+3jXgibFVh95//ejzKNYJTFUP
	 o7evoak+2poHNt9hOTdxQupYnGgDEo5w1ObEelzpY4mNe5RhDGbCRPuQAEArO6j3fgaNi
	 F8atA2d5gijFueN65YqTQ91ivkzN90pweAjS8G5z9Z3JRRM5ELKw80b9xeP/pF/GNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PXGxgGo/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D2B606A69E;
	Tue,  8 Dec 2026 12:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXGxgGo/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483ED1F00A20;
	Tue,  8 Dec 2026 12:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734024;
	bh=Q7BjsV7JkzxATdEmoIipnlj3LEyHpmJ/9nqQwbyKFQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PXGxgGo/EcbNzCxVI05ijdSEuSkWnxeSQjHO510RLzW/yFct4LrJhPPTeS0tliwvS
	 LDbf7IUk/bvoGYsZ2q9VRA6Mz0Akbn0/++rwbZSwF8+RT1Esb5n8L21xGK1KwoR4fM
	 gRZD4/vVzVSy32X1ItCHHcG5uQ4D69PcPo3Dzr4YdWpybCQhgWTSaGjondlBAZIgRt
	 0tnWBndI+YRwWi4DFxB0GMHBFTvlJy565wh7oxCuq9IX5JD+nWiABBFB52Flfvmlv9
	 NVamt6ftllefYdYUDILzuGY0XT7Va5ISVLjZlSK0Nzz5EuKJ89PKAVzZpnTkxfcwUt
	 z8jFMNxjdNUtw==
Message-ID: <sashiko-outbox-256508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/16] net: ipa: add support for IPA v2.x commands and
 table init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-7-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-7-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:03 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] net: ipa: build failure in ipa_table.c from undefined QMI
  filter types
- [High] net: ipa: DMA UAF of dl_flt_rule_virt on OOM in
  ipa_table_install_filter_rules()
- [High] net: ipa: missing command-channel lock in
  ipa_table_install_filter_rules()
- [Medium] net: ipa: ipa_table_install_filter_rules() returns 0 or 1 on
  OOM
- [Medium] net: ipa: DMA leak in ipa_table_install_filter_rules() on
  route trans failure
- [Medium] net: ipa: inconsistent IPA_OFFSET_MEQ32 layout in
  ipa_flt_eq_meq32()
- [Medium] net: ipa: ipa_ap_route_setup() swallows ipa_cmd_trans_alloc()
  failure
- [Medium] net: ipa: DMA UAF freeing old rules after void
  ipa_trans_commit_wait()
- [Medium] net: ipa: wrong count in ipa_table_exit() causes DMA free
  size mismatch
- [Low] net: ipa: empty commit message body omitting rationale for major
  changes
- [Low] net: ipa: ipa_ap_route_setup() strips __iomem qualifier in
  iowrite32()
- [Low] net: ipa: host-endian DMA writes in ipa_hdr_proc_ctx_setup()
- [Low] net: ipa: ipa_ap_route_setup() strips __iomem qualifier via (u8
  *) cast
--

commit b5f05384b6bb9fb052db77a7eeff8926518f91c7
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add support for IPA v2.x commands and table init
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
The commit message has no body explaining the changes in this patch, includ=
ing
why ipa_cmd_pipeline_clear_wait() is changed from wait_for_completion() to a
1000 ms wait_for_completion_timeout() for all IPA versions rather than only
IPA v2.x.

> diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
> index 8b40210268fbd..b2d17202f2139 100644
> --- a/drivers/net/ipa/ipa_table.c
> +++ b/drivers/net/ipa/ipa_table.c

[ ... ]

> @@ -712,14 +742,663 @@ bool ipa_table_mem_valid(struct ipa *ipa, bool fil=
ter)

[ ... ]

> +static void ipa_ap_route_setup(struct ipa *ipa)
> +{
> +	const struct ipa_mem *mem;
> +
> +	if (ipa->version > IPA_VERSION_2_6L)
> +		return;
> +	struct ipa_trans *trans;
> +	u32 endpoint_id;
> +	u32 first;
> +	u32 count;
> +	u32 offset;
> +	u32 i;

[Severity: Low]
This isn't a bug, but local variable declarations appear after an executable
return statement here, which violates kernel C style.  The (u8 *) cast on
ipa->reg_virt later in this function also drops the __iomem annotation.

[ ... ]

> +	trans =3D ipa_cmd_trans_alloc(ipa, 2);
> +	if (!trans) {
> +		dev_err(ipa->dev, "no transaction for AP route table\n");
> +		return;
> +	}

[Severity: Medium]
Should ipa_ap_route_setup() return an error instead of void when
ipa_cmd_trans_alloc() fails?  As written, ipa_table_setup() returns 0 even
though the AP route tables and ENDP_INIT_ROUTE were never programmed, leavi=
ng
AP uplink routing silently broken.

[ ... ]

> +	endpoint_id =3D ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id;
> +	offset =3D IPA_V2_ENDP_INIT_ROUTE_OFFSET + endpoint_id * sizeof(u32);
> +	iowrite32(first, (u8 *)ipa->reg_virt + offset);
> +}

[Severity: Low]
Why cast ipa->reg_virt to (u8 *) here?  That strips the __iomem qualifier a=
nd
triggers sparse address-space warnings; the other MMIO accesses in this file
pass ipa->reg_virt + offset directly.

[ ... ]

> +static u8 *ipa_flt_eq_meq32(u8 *ptr,
> +			    const struct ipa_ipfltr_mask_eq_32 *eq)
> +{
> +	*ptr++ =3D eq->offset;
> +	put_unaligned_le32(eq->mask, ptr);
> +	ptr +=3D sizeof(u32);
> +	put_unaligned_le32(eq->value, ptr);
> +	ptr +=3D sizeof(u32);
> +
> +	return ipa_rule_pad(ptr);
> +}

[Severity: High]
Does this patch compile on its own with CONFIG_QCOM_IPA enabled?
ipa_flt_eq_meq32(), ipa_flt_rule_write(), and ipa_table_install_filter_rule=
s()
dereference struct ipa_ipfltr_mask_eq_32, struct ipa_filter_spec, struct
ipa_filter_rule, struct ipa_ipfltr_range_eq_16, struct ipa_ipfltr_mask_eq_1=
28,
and struct ipa_install_fltr_rule_req, and use IPA_QMI_MAX_FILTERS,
IPA_QMI_IP_TYPE_V4, and IPA_QMI_IP_TYPE_V6.  None of those definitions exist
yet at this commit; they are only added later in commit "net: ipa: add WAN
filter rule handling", breaking git bisect across the intermediate commits.

[ ... ]

> +/* Match-all rule: a masked comparison with a zero mask matches anything=
 */
> +static u8 *ipa_flt_rule_write_match_all(u8 *buf, u32 rt_index)
> +{
> +	u8 *ptr =3D buf;
> +	u32 hdr;
> +
> +	hdr =3D 4;			/* one offset_meq_32 equation */
> +	hdr |=3D (rt_index & 0x1f) << 21;
> +	put_unaligned_le32(hdr, ptr);
> +	ptr +=3D sizeof(u32);
> +
> +	*ptr++ =3D 16;			/* offset (zero mask matches any) */
> +	ptr =3D ipa_rule_pad(ptr);
> +	put_unaligned_le32(0, ptr);	/* mask */
> +	ptr +=3D sizeof(u32);
> +	put_unaligned_le32(0, ptr);	/* value */
> +	ptr +=3D sizeof(u32);
> +
> +	return ptr;
> +}

[Severity: Medium]
Which binary layout does IPA v2.x hardware expect for the IPA_OFFSET_MEQ32_0
equation?  ipa_flt_rule_write_match_all(), ipa_rt_rule_write_match_all(), a=
nd
ipa_table_init() pad immediately after the 1-byte offset so mask and value
sit at +4 and +8, whereas ipa_flt_eq_meq32() writes mask and value unaligned
at +1 and +5 and pads only at the end.

If hardware expects the word-aligned layout, real modem filter rules with
non-zero masks encoded by ipa_flt_eq_meq32() will have mask and value shift=
ed
by 3 bytes and will be misparsed.  Also, ipa_table_init() writes only a sin=
gle
byte (((u8 *)filter_rule_virt)[16] =3D 0) for the 32-bit rule terminator,
relying implicitly on dma_alloc_coherent() zeroing.

[ ... ]

> +	ctx =3D ipa->proc_ctx_virt;
> +	ctx[0] =3D 1 | (1 << 8) | (IPA_QMAP_HDR_LEN << 16);	/* HDR_ADD */
> +	ctx[1] =3D (u32)ipa->hdr_table_addr;
> +	ctx[2] =3D 0;						/* END */

[Severity: Low]
Should ctx be __le32 * and use cpu_to_le32() here?  Writing host-endian u32
values into coherent DMA memory read by little-endian IPA hardware will bre=
ak
QMAP header insertion on big-endian kernels.

[ ... ]

> +	for (i =3D 0; i < 2; i++) {
> +		size_t size;
> +
> +		if (!count[i])
> +			continue;
> +		size =3D (count[i] + 1) * IPA_V2_FLT_RULE_MAX_SIZE +
> +		       sizeof(u32);
> +		ipa->modem_flt_rule_virt[i] =3D
> +			dma_alloc_coherent(ipa->dev, size,
> +					   &ipa->modem_flt_rule_addr[i],
> +					   GFP_KERNEL);
> +		if (!ipa->modem_flt_rule_virt[i]) {
> +			ipa->modem_flt_rule_virt[i] =3D old_virt[i];
> +			ipa->modem_flt_rule_addr[i] =3D old_addr[i];
> +			ipa->modem_flt_rule_size[i] =3D old_size[i];
> +			goto err_free;
> +		}
> +		ipa->modem_flt_rule_size[i] =3D size;
> +		memset(ipa->modem_flt_rule_virt[i], 0, size);
> +	}

[Severity: Medium]
Does ipa_table_install_filter_rules() return 0 or 1 instead of -ENOMEM when
dma_alloc_coherent() fails here, or on the subsequent dl_flt_rule_virt and
pipe5_base allocations?  None of those three error paths assign ret =3D -EN=
OMEM
before jumping to err_free, so the function returns the stale non-negative
value from pm_runtime_get_sync() and hides the allocation failure from call=
ers.

> +	dl_old_virt =3D ipa->dl_flt_rule_virt;
> +	dl_old_addr =3D ipa->dl_flt_rule_addr;
> +	dl_old_size =3D ipa->dl_flt_rule_size;

[Severity: High]
Can an allocation failure in the modem_flt_rule_virt loop above cause a DMA
use-after-free of ipa->dl_flt_rule_virt?

Because dl_old_virt is initialized to NULL and not saved from
ipa->dl_flt_rule_virt until here, jumping to err_free from the
modem_flt_rule_virt loop leaves dl_old_virt as NULL.  When
ipa->dl_flt_rule_virt already holds a live rule buffer, the check
(ipa->dl_flt_rule_virt !=3D dl_old_virt) at err_free evaluates true and fre=
es
the active DMA buffer while the IPA IPv4 and IPv6 filter tables in SRAM sti=
ll
point to its DMA address.

[ ... ]

> +	trans =3D ipa_cmd_trans_alloc(ipa, 8);
> +	if (!trans) {
> +		dev_err(ipa->dev, "no transaction for filter table update\n");
> +		ret =3D -EBUSY;
> +		goto err_free;
> +	}

[Severity: High]
What serializes ipa_table_install_filter_rules() against other runtime users
of the AP command TX channel?

When a modem crash or shutdown triggers the remoteproc SSR notifier while a
QMI INSTALL_FILTER_RULE request is running on the QMI server workqueue, both
paths allocate transactions on IPA_ENDPOINT_AP_COMMAND_TX without a lock:

CPU0 (QMI server wq)              CPU1 (remoteproc SSR notifier)
ipa_table_install_filter_rules()  ipa_modem_crashed()
  ipa_cmd_trans_alloc()             ipa_table_reset()
    ipa_channel_trans_alloc()         ipa_channel_trans_alloc()
      read trans_info->free_id          read same trans_info->free_id
      memset(trans, 0, ...)             memset(trans, 0, ...)  <-- corrupts

Because ipa_channel_trans_alloc(), ipa_trans_pool_alloc_common(), and
ipa_cmd_payload_alloc() update trans_info->free_id, sg_pool.free, and
cmd_pool.free without locking, concurrent callers can overwrite an active
struct ipa_trans and hand out overlapping SGLs and DMA command payloads.
Adding a mutex to serialize runtime command-channel users and table updates
would prevent this.

[ ... ]

> +	ipa_trans_commit_wait(trans);

[Severity: Medium]
Can freeing old_virt[i] and dl_old_virt after ipa_trans_commit_wait() cause=
 a
DMA use-after-free?

ipa_trans_commit_wait() returns void and only logs an error if its 100 ms w=
ait
times out, which also happens if bam_trans_commit() returns early on a
descriptor preparation or submission failure.  When that occurs, the hardwa=
re
SRAM filter tables still point to old_addr[i] and dl_old_addr, but this
function still calls dma_free_coherent() on the old buffers.

[ ... ]

> +		trans =3D ipa_cmd_trans_alloc(ipa, 2 * n);
> +		if (!trans) {
> +			dev_err(ipa->dev,
> +				"no transaction for route table update\n");
> +			ret =3D -EBUSY;
> +			goto out_power_put;
> +		}

[Severity: Medium]
Does jumping directly to out_power_put here leak old_virt[] and dl_old_virt?
By this point struct ipa has already been updated to point to the new buffe=
rs
and the filter table update has been committed, so skipping the
dma_free_coherent() cleanup below permanently leaks the replaced DMA buffer=
s.

[ ... ]

> @@ -766,8 +1583,88 @@ void ipa_table_exit(struct ipa *ipa)
>  	u32 count =3D max_t(u32, 1 + ipa->filter_count, ipa->route_count);
>  	struct device *dev =3D ipa->dev;
>  	size_t size;
> +	u32 i;
> +
> +	size =3D IPA_ZERO_RULE_SIZE(ipa->version) +
> +	       (1 + count) * IPA_TABLE_ENTRY_SIZE(ipa->version);

[Severity: Medium]
Does ipa_table_exit() pass the wrong size to dma_free_coherent() for
ipa->table_virt on IPA v2.5 and v2.6L?

ipa_table_init() computes count =3D max_t(u32, ipa->filter_count,
ipa->route_count), so (1 + count) already includes the filter bitmap slot.
ipa_table_exit() uses max_t(u32, 1 + ipa->filter_count, ipa->route_count)
before adding 1 again, double-counting the bitmap slot whenever
filter_count >=3D route_count.  With the IPA v2.5 and v2.6L memory maps in
commit "net: ipa: add hw config describing IPA v2.x hardware"
(filter_count =3D 21, route_count =3D 15), ipa_table_init() allocates 92 by=
tes
while ipa_table_exit() frees 96 bytes, triggering CONFIG_DMA_API_DEBUG
warnings.  Using max_t(u32, ipa->filter_count, ipa->route_count) here (or
storing ipa->table_size) would keep them in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D7
