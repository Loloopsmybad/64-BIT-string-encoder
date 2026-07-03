const std = @import("std");
const print = std.debug.print;
pub fn main() !void {
    const ssd = 33;
    const name = "nigger";
    var list = [4]i32{ 2, 3, 1, 3 };
    var a24_bits: [100*24]u8 = undefined;
    list[2] = 22;
    print("lol {d} {s} {d} \n", .{ ssd, name, list[0] });

    print("WHATS YOUR NAME NIGGER ? ", .{});

    var buffer: [1028]u8 = undefined;
    const stdin = std.io.getStdIn().reader();
    if (try stdin.readUntilDelimiterOrEof(buffer[0..], '\n')) |raw_input| {
        const input = std.mem.trimRight(u8, raw_input, "\r\n ");

        print("hello,{s}!\n", .{input});

        var binary_buffer: [100*8]u8 = undefined;
        var pos: usize = 0;
        for (input) |ch| {
            const wr = try std.fmt.bufPrint(binary_buffer[pos..], "{b:0>8}", .{ch});
            pos += wr.len;
        }
        const x = binary_buffer[0..pos];
        print("{s} \n ", .{x});

        var index: usize = 0;
        var i: usize = 0;

        while (i < x.len) : (i += 24) {
            var end = i + 24;
            if (end > x.len) {
                end = x.len;
            }
            const z = x[i..end];

            if (z.len != 24) {
                
                const lol = try std.fmt.bufPrint(a24_bits[index..], "{s:0>24}", .{z});
                print("{s} niigger ", .{lol});
            } else {
                print("{s}  ", .{z});
                @memcpy(a24_bits[index..index+24], z);
            }
            index += 24;
        }
        var n: usize = 0;
        var block_num: usize = 1;
        while (n < index) : (n += 24) {
            print("\n Block {d}: {s}\n", .{ block_num, a24_bits[n .. n + 24] });
            block_num += 1;
        }
        print("{s}\n",.{a24_bits[0..index]});
        n = 0;
        while (n < index) : (n += 6) {
            const bittt = a24_bits[n .. n + 6];
            const value = try std.fmt.parseInt(u6, bittt, 2);
            const en= get_val(value);
            print("{c}",.{en});
        }
    
    }
    

}

fn get_val(xy:u6) u8{
    return switch(xy){
        0 =>'A',
        1 =>'B',
        2 =>'C',
        3 =>'D',
        4 =>'E',
        5 =>'F',
        6 =>'G',
        7 =>'H',
        8 =>'I',
        9 =>'J',
        10=>'K',
        11=>'L',
        12=>'M',
        13=>'N',
        14=>'O',
        15=>'P',
        16=>'Q',
        17=>'R',
        18=>'S',
        19=>'T',
        20=>'U',
        21=>'V',
        22=>'W',
        23=>'X',
        24=>'Y',
        25=>'Z',
        26=>'a',
        27=>'b',
        28=>'c',
        29=>'d',
        30=>'e',
        31=>'f',
        32=>'g',
        33=>'h',
        34=>'i',
        35=>'j',
        36=>'k',
        37=>'l',
        38=>'m',
        39=>'n',
        40=>'o',
        41=>'p',
        42=>'q',
        43=>'r',
        44=>'s',
        45=>'t',
        46=>'u',
        47=>'v',
        48=>'w',
        49=>'x',
        50=>'y',
        51=>'z', 
        52...61 => '0' + (xy - 51), 
        62 => '+',
        63 => '/',
    };
}