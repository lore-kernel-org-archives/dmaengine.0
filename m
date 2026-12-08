Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744187;
	b=lSqOEBEEe3br0OS0+PoST8RJ8YyEtaPqWs/l7IwrymuyijY5+Be5I6njrfG6bZIhRMOB
	 JXyXCRt3zq3rBlk+W95/pBEwfAm8Av4Q4kBxirIUHyPYQpoVoUgYjOy5Ize41HzgzNTPn
	 2h89VVpwpZirqnwNibxlJBk32o+/grhvPuf8g1K9WoCjnbXsybla5kNJ1Ym4FD4kOMsEm
	 TZug55WpUSvwTKdp7UglYoqA9c2DCGhPRH1FYZPDJQ+OpQBmZg4AUAQNP+u2wBzsknFDk
	 FuaZxFhKstd80qJ0b/qeQxWXwXchcI+uKTWO0DdpR51ucssWD3RBusM0PvHYZ7yBD9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
	b=kCQnsaE8k39/XdiOXvPoF5cB6oq0epcX7erhCSxQg+4qB/uF+lNK6XKYKm0qN49P/Pxi
	 aYJ0ybo4oh4eJ4jZyHMlWhOOQABrY/bOUO60ZDJj43cHyNMdzAhUZsILS66YapHBN+rz6
	 JEa5uTTtdk00ZNp7k2J6p0miTx6eJAJ9rg8CJyfM5Rr7pOUEzfBKEaptM56FgBevZ42YR
	 urSl80wnWzX/s5lUdqZ36nE4e1SPmbFQiM4MvwGhOdtWWaQl87dNwCQOUJn/APuo8cuHq
	 4nWp2DlfHYTUatXoR0GnXRKZ9o4tdYylhfU6UdhwASE0IrbHZu3jcqfH07j5yaqPahg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCrd4KEY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4176606A339
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4176606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCrd4KEY
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1497500b3a.2
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:36:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796744186; cv=none;
        d=google.com; s=arc-20260327;
        b=d3iU6g/8dPj0EJaG7ImimmTNY5QdLWzS9fEcPnsUSAGOvAJPR7Mv5OIfG78NFzJdw9
         mCx3N8U1K0zyO/KRFY+NCkbjUJtlmwBzxuvYbloIASjzTEX3m+KMOc3hPUUrQCHDTp89
         n7QWUkE9W9Ivq205SjNZnm/izDQYJblt3CzPOniDHBhLkREUyRnNliKRzM/I+RU56f9A
         iVT3u0E8PwDOUg+7qRi6YdE1n0UhWP/B5rrVNuEwc9aQqKleLBUyfi6oX4nb6RP6km8g
         ZJq5JYIXVuMDFCqyp8DiVyLLm/bQRQZGmeRjgeVGg7Y7uLfgQ+LJKkqbqVbmcnDPolfv
         2ndg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
        fh=hC+tK1vqKEiJ+nb/vf01VDG/ag8GdIpyhHW3R6AgYbQ=;
        b=AZAENWxQAOlG74SB/GNWfgIQ5ckM+ByL5VayeRBpIAMgV89GLeo4PFZeNR/wvXHt92
         Ji9tKd/f9TvLxNF0vSrhA8ZfDyTkH6ejzEe/TA4wE9/lgkFejUQqBngaDwWGSMo7cYC0
         fo415dZN9ec9DW3hJnNg6wIJ9Z3u9HrRbo5pyp9yRVPBJx8n1ixkrUFy1mVuVlcNJ86W
         9TW/yA7MaBmCkbMmVtUDgtLIET83Sfm2bLMRXw19AuOpQTrBgkPJ8qhx0Ec5NVtUEyJY
         zX/FE0aYNbQ2xIoEFPKlDGYAp1Et7g/+G4yXk7yFZ3HmKk9e4LcmzBFEZnBfX7VQx39O
         X+Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744186; x=1797348986; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
        b=dCrd4KEYuQnc/IN6eS+HessgG9ewsYXbLVbQYq8LmaTxCPmXzKz+1nYP9F5pojGr4S
         hUVMRMrV46n+vyERyxwZQxRqcwaUKEJ7ingNd67vV290w87wbptoukXgM66+OEfTqU0I
         mUxrP9dEnc5rN1dhxfSX248GvGHlQw894QrWTjW3fvcmuTPndMm4ap2T8T6EK9IEwD9T
         5+eKBwpQEtoJ5qaGaP3SvbDNzG/Oc78sjQdT4/YJEE5TKQOjGdsqFRA8yXHk45ZkY6NN
         1Js8OwZy0Qhy/uOaKa8qUIIV2M0EUkGiYJJKT2XUC7eyn7CWnDDGjFFfhcJzc4mXs0q5
         TgKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744186; x=1797348986;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
        b=SqP9ynFmbYN68CQfVIJ7TqtYjgfpGHHGdFMbiZRdJ1lPT8esAfpnPXPfa7l981xJ7L
         U3YoGiKDaz7okHahhc87hGcefcVa0XuYIl53hKQ9TFKAhLn1xSpxrKkv8RSo+wk8m38x
         JXjMJWxWn8B5Z4FWPScxoIes0GQLLpQaZ7uoeSNBjfzdizyOSYDe8Lly+fXMIWz9/aus
         rC3KI1WvoA7m5UzZWmGnTgbqvAE1g1L11wgOot/0101n06eC1WIvRWP0cpz+x3jjoGaN
         mTWqhpq9AIsmUbApFBJgij9iOXNHQd3+1BUZ4xO/tWpF36kuuFR+9b2eRVWWzpQRBK7l
         ClBQ==
X-Forwarded-Encrypted: i=1; AL+hErGvS22xi97V9ARH/nO18YouJgYcnFbBfRfLkLCPe2KybM7bBTpATrG/depZ0keV5vOGzzKelJtsV90=@vger.kernel.org
X-Gm-Message-State: APuU4Z86Qa6QuUDma5M86q7+w8EEOFptgR2eAqu1G2VWHzijHevAxJ5w
	ByzMxWih4E7OYK+uR6CoPHpxE0hyr3LjBMp9bCVSRpNalBW4yJE+xA53r0AjyszXTx14HJS+HWE
	8y5bMDbWTL1K86VpCK0CHyWKKutW5kVs=
X-Gm-Gg: AZFdTZeNId0H0VNK/ZGs7OiCK5c8stOpMemh5PP/PSx0cQQf0q9SYQRKN+mtqBHz1UV
	DHHUqZ+29kbbxxduzh6GvDhI44apCsiv1wNcm6OrC59QePZIpx0jXFjx5gxO+hLJscbytXXMyab
	9fYfRsTpL0G1YUDyE1aEUer9JR4wucWgPmaIgdZ46jDnJEAc6JM3N3J0Bkp6I0qRqR6VTwtQs6Y
	6Zi7dosDyiPvjedfNRp021sdp/KVMEqzPxBK9eJBmyuY2qYPE/EVX4XFnvRsxOYhZm+Zcu0fdzX
	uK2HGvVpoBS/Pk4DVC+J9UBEo0pmJsGCJdupjOD8vfZ3ViXE1GDWruAab5RbaDqLsEs7fGaq/y1
	bA/UGmsJJ0GXyFvpoif2DNTQhEx5mAipns8tgyObnduKcV6bQlmnUI/jeQ3YFUH0IDCg9E4E=
X-Received: by 2002:a05:6a00:909b:b0:8a0:3ed7:93a3 with SMTP id
 d2e1a72fcca58-8de2d32fc75mr13590191b3a.29.1796744186156; Tue, 08 Dec 2026
 07:36:26 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1794315350.git.allen.lkml@gmail.com> <717bb0b82658f1dd800f6b1bc06b9cf283f77361.1794315350.git.allen.lkml@gmail.com>
 <sashiko-outbox-207180@kernel.org> <avt4PU04jy8a4e_i@SMW015318>
 <CAOMdWS++nM+r8G+YUj-hk48KKvYH23yv2f-4X9C5F6n+KZqJ+w@mail.gmail.com> <awALJBGCtHvZuJnh@parshuram>
In-Reply-To: <awALJBGCtHvZuJnh@parshuram>
From: Allen <allen.lkml@gmail.com>
Date: Tue, 8 Dec 2026 08:36:10 -0700
X-Gm-Features: Aa3M54qnqU2GXvxTmiA_nbwvMWbCRrosU61gwXvJEOe77wpgZptQlpZfdY5G19Q
Message-ID: <CAOMdWSKeZf3kJh_7nYmSWEPn1gei=5z0SC+_54eWHO8=twvwyg@mail.gmail.com>
Subject: Re: [PATCH v4 02/33] dmaengine: back channel BH helpers with WQ_BH
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.li@oss.nxp.com>, sashiko-reviews@lists.linux.dev, 
	dmaengine@vger.kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"

> > > > Can dmaengine_kill_bh() return with chan->bh_work still queued on the
> > > > workqueue?
> > > >
> > > > Unlike tasklet_kill(), which holds TASKLET_STATE_SCHED while waiting for a
> > > > running tasklet to finish so concurrent tasklet_schedule() calls cannot
> > > > re-queue it, process_one_work() clears WORK_STRUCT_PENDING_BIT before
> > > > invoking dma_chan_bh_entry().  When flush_work() runs while chan->bh_work is
> > > > executing, insert_wq_barrier() places the flush barrier on worker->scheduled,
> > > > ahead of pool->worklist:
> > > >
> > >
> > > Can you check this one?
> >
> >   I have a fix which I am validating, and will post it in a day.
>
> Thanks, I would like to pick it for this cycle...
>
> There are few more sashiko issues on drivers, can you look at these as
> well please
>

Sorry this took longer than a day. v5 is out:
https://lore.kernel.org/all/cover.1796741955.git.allen.lkml@gmail.com/

dmaengine_kill_bh() now uses disable_work_sync() instead of
flush_work(), runs a callback that was still queued, and enables the
work again, so a self re-schedule can no longer outlive it and the
WQ_MEM_RECLAIM flush warning is gone as well.

For the driver reports: xilinx-dma keeps its HI_SOFTIRQ priority through
a new dmaengine_schedule_bh_hi(), and I dropped timb_dma, mpc512x,
sf-pdma and hidma from the series. Those kept their controller tasklets
and only added a second deferral, which is what the reports were about;
they will come back converted as a whole in the follow-up series.

Thanks,
Allen


>
> --
> ~Vinod



-- 
       - Allen
