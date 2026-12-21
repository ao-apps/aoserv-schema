/*
 * aoserv-schema - Database schema for the AOServ Platform.
 * Copyright (C) 2018, 2020, 2021, 2026  AO Industries, Inc.
 *     support@aoindustries.com
 *     7262 Bull Pen Cir
 *     Mobile, AL 36695
 *
 * This file is part of aoserv-schema.
 *
 * aoserv-schema is free software: you can redistribute it and/or modify
 * it under the terms of the GNU Lesser General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * aoserv-schema is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public License
 * along with aoserv-schema.  If not, see <https://www.gnu.org/licenses/>.
 */

/**********************************************************************
 *
 * Checks if an <code>account.Account</code> is the same as, or an ancestor of,
 * another <code>account.Account</code>.
 *
 * $1  the accounting code of the account.Account or ancestor
 * $2  the accounting code of the account.Account or descendent
 *
 *********************************************************************/
create or replace function account.is_account_or_parent (text,text)
returns boolean
as $$
  select
    $1 = $2
    or (
      case when
        (select parent from account."Account" where accounting = $2 ) is null
      then
        false
      else
        account.is_account_or_parent( $1 , (select parent from account."Account" where accounting = $2 ))
      end
    )
  ;
$$ LANGUAGE sql
STABLE
RETURNS NULL ON NULL INPUT;
